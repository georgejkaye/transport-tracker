from __future__ import annotations

import json
from contextlib import asynccontextmanager
from dataclasses import dataclass
from datetime import datetime
from pathlib import Path
from threading import Lock
from typing import Any, AsyncGenerator, Callable, Optional

from api.utils.emails.classes import SmtpConnectionDetails
from fastapi import FastAPI
from fastapi.openapi.utils import get_openapi
from networkx import MultiDiGraph
from psycopg import Connection, DatabaseError, OperationalError

from api.data.bus.pages.bustimes import (
    accept_bustimes_cookies,
    get_bustimes_url,
)
from api.data.selenium.driver import DriverManager
from api.data.train.clients.api import RttApiClient, RttApiClientInterface
from api.db.functions.select.train.operator import (
    select_train_brand_colours_fetchall,
    select_train_brand_summaries_fetchall,
    select_train_operator_colours_fetchall,
    select_train_operator_summaries_fetchall,
)
from api.db.types.register import register_types
from api.db.types.train.operator import (
    TrainBrandColours,
    TrainBrandSummary,
    TrainOperatorColours,
    TrainOperatorSummary,
)
from api.network.libraries.networkx import load_osmnx_graphml
from api.utils.emails.manager import EmailManager
from api.utils.environment import (
    get_env_variable,
    get_mandatory_env_variable,
    get_mandatory_int_env_variable,
    get_mandatory_secret,
)


@dataclass
class OperatorBrandLookup:
    operators: dict[int, TrainOperatorColours]
    brands: dict[int, TrainBrandColours]


conn: Optional[Connection] = None
conn_lock = Lock()
network: Optional[MultiDiGraph[int]] = None
operator_brand_lookup: Optional[OperatorBrandLookup] = None
rtt_api_client: Optional[RttApiClientInterface] = None
driver: Optional[DriverManager] = None
email_manager: Optional[EmailManager] = None


@asynccontextmanager
async def lifespan(app: FastAPI) -> AsyncGenerator[None, None]:
    print("Initialising api", flush=True)
    global conn
    built_conn = _initialise_mandatory_dependency(
        "db connection", _initialise_db_conn
    )
    conn = built_conn
    global network
    network = _initialise_network()
    global operator_brand_lookup
    operator_brand_lookup = _initialise_mandatory_dependency(
        "operator brand lookup",
        lambda: _initialise_train_operator_brand_lookup(built_conn),
    )
    global driver
    driver = _initialise_optional_dependency(
        "selenium driver", _initialise_selenium_driver
    )
    global rtt_api_client
    rtt_api_client = _initialise_mandatory_dependency(
        "rtt api client", _initialise_rtt_client
    )
    global email_manager
    email_manager = _initialise_mandatory_dependency(
        "email manager", _initialise_email_manager
    )
    _generate_openapi_json(app)
    yield
    print("Shutting down db connection", flush=True)
    conn.close()
    if driver is not None:
        print("Shutting down selenium driver")
        driver.close()


def get_db_connection() -> Connection:
    global conn
    # Some routes run in worker threads, so only let one of them reconnect
    with conn_lock:
        if conn is None:
            raise RuntimeError("DB connection not initialised")
        if not _is_db_conn_alive(conn):
            print("DB connection lost, reconnecting", flush=True)
            conn.close()
            conn = _initialise_db_conn()
        return conn


def get_network() -> MultiDiGraph[int]:
    if network is None:
        raise RuntimeError("Network not initialised")
    return network


def get_operator_brand_lookup() -> OperatorBrandLookup:
    if operator_brand_lookup is None:
        raise RuntimeError("Operator brand lookup not initialised")
    return operator_brand_lookup


def get_rtt_api_client() -> RttApiClientInterface:
    if rtt_api_client is None:
        raise RuntimeError("RTT API client not initialised")
    return rtt_api_client


def get_email_manager() -> EmailManager:
    if email_manager is None:
        raise RuntimeError("Email manager not initialised")
    return email_manager


def get_train_operator_brand_colour_by_lookup(
    operator_brand_lookup: OperatorBrandLookup,
    operator_id: int,
    brand_id: Optional[int],
) -> Optional[str]:
    if (
        brand_id is not None
        and (brand := operator_brand_lookup.brands.get(brand_id)) is not None
    ):
        return brand.bg_colour
    if (
        operator := operator_brand_lookup.operators.get(operator_id)
    ) is not None:
        return operator.bg_colour
    return "#000000"


def get_train_operator_brand_colour(
    operator_id: int, brand_id: Optional[int]
) -> Optional[str]:
    operator_brand_lookup = get_operator_brand_lookup()
    return get_train_operator_brand_colour_by_lookup(
        operator_brand_lookup, operator_id, brand_id
    )


def _initialise_train_operator_brand_lookup(
    conn: Connection,
) -> OperatorBrandLookup:
    operator_details = select_train_operator_colours_fetchall(conn)
    brand_details = select_train_brand_colours_fetchall(conn)
    operators: dict[int, TrainOperatorColours] = {}
    brands: dict[int, TrainBrandColours] = {}
    for operator in operator_details:
        operators[operator.train_operator_id] = operator
    for brand in brand_details:
        brands[brand.train_brand_id] = brand
    return OperatorBrandLookup(operators, brands)


def _is_db_conn_alive(conn: Connection) -> bool:
    try:
        conn.execute("SELECT 1")
        # Commit rather than roll back, as the connection is shared and another
        # thread may be part way through writing something
        conn.commit()
    except OperationalError:
        return False
    except DatabaseError:
        # The server replied, but it may also have closed the connection
        return not conn.closed
    return True


def _initialise_db_conn() -> Connection:
    conn = Connection.connect(
        dbname=get_mandatory_env_variable("DB_NAME"),
        user=get_mandatory_env_variable("DB_USER"),
        password=get_mandatory_secret("DB_PASSWORD_FILE"),
        host=get_env_variable("DB_HOST"),
        # Without these a silently dropped connection can block for minutes
        connect_timeout=5,
        keepalives_idle=60,
        tcp_user_timeout=5000,
    )
    try:
        register_types(conn)
    except Exception:
        conn.close()
        raise
    return conn


def _initialise_network() -> MultiDiGraph[int]:
    network_path = get_mandatory_env_variable("NETWORK_PATH")
    network = load_osmnx_graphml(network_path)
    return network


def _initialise_selenium_driver() -> Optional[DriverManager]:
    if get_mandatory_env_variable("API_ENV") == "ci":
        return None
    bustimes_preload = (get_bustimes_url(), accept_bustimes_cookies)
    driver = DriverManager(headless=True, preloads=[bustimes_preload])
    return driver


def _initialise_rtt_client() -> RttApiClientInterface:
    return RttApiClient()


def _generate_openapi_json(app: FastAPI) -> Optional[dict[str, Any]]:
    openapi_output = get_env_variable("OPENAPI_OUTPUT")
    if openapi_output is None or openapi_output == "":
        print("Skipping openapi json generation")
        return None
    openapi_json_path = Path(openapi_output)
    openapi_json_path.parent.mkdir(parents=True, exist_ok=True)
    openapi = get_openapi(
        title="Transport tracker",
        version=get_mandatory_env_variable("VERSION"),
        routes=app.routes,
    )
    with open(openapi_json_path, "w") as f:
        json.dump(openapi, f)
    return openapi


def _initialise_email_manager() -> Optional[EmailManager]:
    smtp_host = get_env_variable("SMTP_HOST")
    if smtp_host is None:
        smtp = None
    else:
        smtp = SmtpConnectionDetails(
            smtp_host,
            get_mandatory_int_env_variable("SMTP_PORT", 587),
            get_mandatory_env_variable("SMTP_USER"),
            get_mandatory_secret("SMTP_PASSWORD_FILE"),
        )
    return EmailManager(
        smtp,
        get_mandatory_env_variable("FROM_EMAIL"),
        get_env_variable("DISPLAY_NAME"),
    )


def _initialise_dependency[T](
    dependency_name: str, init: Callable[[], Optional[T]]
) -> Optional[T]:
    print(f"Initialising {dependency_name}", flush=True)
    before_time = datetime.now()
    dependency = init()
    after_time = datetime.now()
    duration_seconds = (after_time - before_time).total_seconds()
    if dependency is None:
        return None
    print(
        f"Initialised {dependency_name} in {duration_seconds}s",
        flush=True,
    )
    return dependency


def _initialise_mandatory_dependency[T](
    dependency_name: str, init: Callable[[], Optional[T]]
) -> T:
    dependency = _initialise_dependency(dependency_name, init)
    if dependency is None:
        raise RuntimeError(f"Could not initialise dependency {dependency_name}")
    return dependency


def _initialise_optional_dependency[T](
    dependency_name: str, init: Callable[[], Optional[T]]
) -> Optional[T]:
    dependency = _initialise_dependency(dependency_name, init)
    if dependency is None:
        print(f"Skipping dependency {dependency_name}")
        return None
    return dependency

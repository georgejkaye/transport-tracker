from __future__ import annotations

import json
from contextlib import asynccontextmanager
from dataclasses import dataclass
from pathlib import Path
from typing import AsyncGenerator, Optional

from fastapi import FastAPI
from fastapi.openapi.utils import get_openapi
from networkx import MultiDiGraph
from psycopg import Connection

from api.data.train.clients.api import RttApiClient
from api.db.functions.select.train.operator import (
    select_train_operator_details_fetchall,
)
from api.db.types.register import register_types
from api.db.types.train.operator import (
    TrainOperatorDetailsOutData,
)
from api.network.libraries.networkx import load_osmnx_graphml
from api.utils.emails import EmailManager
from api.utils.environment import (
    get_env_variable,
    get_mandatory_env_variable,
    get_secret,
)


@dataclass
class OperatorBrandLookup:
    operators: dict[int, TrainOperatorDetailsOutData]
    brands: dict[int, TrainOperatorDetailsOutData]


network_path = get_env_variable("NETWORK_PATH")

conn: Optional[Connection] = None
network: Optional[MultiDiGraph[int]] = None
operator_brand_lookup: Optional[OperatorBrandLookup] = None
rtt_api_client: Optional[RttApiClient] = None
email_manager: Optional[EmailManager] = None


@asynccontextmanager
async def lifespan(app: FastAPI) -> AsyncGenerator[None, None]:
    if (network_path) is None:
        raise RuntimeError("Could not get environment variable NETWORK_PATH")
    global conn
    print("Initialising api", flush=True)
    conn = Connection.connect(
        dbname=get_env_variable("DB_NAME"),
        user=get_env_variable("DB_USER"),
        password=get_secret("DB_PASSWORD_FILE"),
        host=get_env_variable("DB_HOST"),
    )
    register_types(conn)
    print("Initialised db connection", flush=True)
    global network
    network = load_osmnx_graphml(network_path)
    print("Initialised train network")
    global operator_brand_lookup
    operator_brand_lookup = initialise_train_operator_brand_lookup(conn)
    print("Initialised train operator brand lookup", flush=True)
    global rtt_api_client
    rtt_api_client = RttApiClient()
    print("Initialised RTT API client", flush=True)
    global email_manager
    email_manager = EmailManager(
        get_env_variable("SMTP_SERVER"),
        (
            int(port)
            if (port := get_env_variable("SMTP_PORT")) is not None
            else None
        ),
        get_env_variable("SMTP_USER"),
        get_secret("SMTP_PASSWORD_FILE"),
        get_env_variable("FROM_EMAIL"),
        get_env_variable("FROM_DISPLAY_NAME"),
    )
    openapi_output = get_env_variable("OPENAPI_OUTPUT")
    if openapi_output is not None and openapi_output != "":
        openapi_json_path = Path(openapi_output)
        openapi_json_path.parent.mkdir(parents=True, exist_ok=True)
        openapi = get_openapi(
            title="Transport tracker",
            version=get_mandatory_env_variable("VERSION"),
            routes=app.routes,
        )
        with open(openapi_json_path, "w") as f:
            json.dump(openapi, f)
        print("Generated openapi json", flush=True)
    yield
    print("Shutting down db connection", flush=True)
    conn.close()


def get_db_connection() -> Connection:
    if conn is None:
        raise RuntimeError("DB connection not initialised")
    return conn


def get_network() -> MultiDiGraph[int]:
    if network is None:
        raise RuntimeError("Network not initialised")
    return network


def get_operator_brand_lookup() -> OperatorBrandLookup:
    if operator_brand_lookup is None:
        raise RuntimeError("Operator brand lookup not initialised")
    return operator_brand_lookup


def get_rtt_api_client() -> RttApiClient:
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


def initialise_train_operator_brand_lookup(
    conn: Connection,
) -> OperatorBrandLookup:
    operator_details = select_train_operator_details_fetchall(conn)
    operators: dict[int, TrainOperatorDetailsOutData] = {}
    brands: dict[int, TrainOperatorDetailsOutData] = {}
    for operator in operator_details:
        if operator.is_brand:
            brands[operator.train_operator_id] = operator
        else:
            operators[operator.train_operator_id] = operator
    return OperatorBrandLookup(operators, brands)

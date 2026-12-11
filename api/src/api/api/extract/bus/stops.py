from dataclasses import dataclass
from datetime import datetime
from decimal import Decimal
from typing import Optional

from fastapi import HTTPException, Request
from psycopg import Connection

from api.api.pagination import (
    Page,
    create_page,
    get_first_row,
    get_paginated_results,
)
from api.db.functions.select.bus.user.stop import (
    select_transport_user_bus_stop_details_by_user_id_page_fetchone,
    select_transport_user_bus_stop_details_legs_count_by_user_id_fetchone,
    select_transport_user_bus_stop_summaries_by_user_id_page_fetchall,
    select_transport_user_bus_stop_summaries_count_by_user_id_fetchone,
)
from api.db.types.bus.user.stop import (
    TransportUserBusStopLegSummary,
    TransportUserBusStopSummary,
)


@dataclass
class TransportUserBusStopDetails:
    stop_id: int
    atco_code: Optional[str]
    naptan_code: Optional[str]
    stop_name: Optional[str]
    landmark_name: Optional[str]
    street_name: Optional[str]
    indicator: Optional[str]
    bearing: Optional[str]
    locality_name: Optional[str]
    town_name: Optional[str]
    latitude: Optional[Decimal]
    longitude: Optional[Decimal]
    stop_legs: Page[TransportUserBusStopLegSummary]


def get_bus_stop_summary_page(
    conn: Connection,
    user_id: int,
    start_datetime: Optional[datetime],
    end_datetime: Optional[datetime],
    page: int,
    size: int,
    request: Request,
) -> Page[TransportUserBusStopSummary]:
    return get_paginated_results(
        lambda: select_transport_user_bus_stop_summaries_count_by_user_id_fetchone(
            conn, user_id, start_datetime, end_datetime
        ),
        lambda rows_to_return, first_row: select_transport_user_bus_stop_summaries_by_user_id_page_fetchall(
            conn,
            user_id,
            start_datetime,
            end_datetime,
            first_row,
            rows_to_return,
        ),
        size,
        page,
        request,
    )


def get_bus_stop_details_page_by_stop_id(
    conn: Connection,
    user_id: int,
    stop_id: int,
    page: int,
    size: int,
    request: Request,
) -> Optional[TransportUserBusStopDetails]:
    return _get_bus_stop_details_page(
        conn, user_id, stop_id, None, page, size, request
    )


def get_bus_stop_details_page_by_atco(
    conn: Connection,
    user_id: int,
    atco: str,
    page: int,
    size: int,
    request: Request,
) -> Optional[TransportUserBusStopDetails]:
    return _get_bus_stop_details_page(
        conn, user_id, None, atco, page, size, request
    )


def _get_bus_stop_details_page(
    conn: Connection,
    user_id: int,
    stop_id: Optional[int],
    atco: Optional[str],
    page: int,
    size: int,
    request: Request,
) -> Optional[TransportUserBusStopDetails]:
    first_row = get_first_row(size, page)
    stop = select_transport_user_bus_stop_details_by_user_id_page_fetchone(
        conn, user_id, stop_id, atco, first_row, size
    )
    if stop is None:
        return None

    count = (
        select_transport_user_bus_stop_details_legs_count_by_user_id_fetchone(
            conn, user_id, stop_id, atco
        )
    )
    if count is None:
        raise HTTPException(500, "Could not get count")

    return TransportUserBusStopDetails(
        stop.stop_id,
        stop.atco_code,
        stop.naptan_code,
        stop.stop_name,
        stop.landmark_name,
        stop.street_name,
        stop.indicator,
        stop.bearing,
        stop.locality_name,
        stop.town_name,
        stop.latitude,
        stop.longitude,
        create_page(stop.stop_legs, count.count, size, page, request),
    )

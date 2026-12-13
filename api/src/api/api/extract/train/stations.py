from datetime import datetime
from typing import Optional

from fastapi import Request
from psycopg import Connection

from api.api.pagination import Page, get_paginated_results
from api.db.functions.select.train.user.station import (
    select_transport_user_train_station_by_user_id_and_station_crs_fetchone,
    select_transport_user_train_station_by_user_id_and_station_id_fetchone,
    select_transport_user_train_station_count_fetchone,
    select_transport_user_train_stations_user_id_order_visits_fetchall,
)
from api.db.types.train.user.station import (
    TransportUserTrainStationDetails,
    TransportUserTrainStationSummary,
)


def get_transport_user_station_details_by_id(
    conn: Connection,
    user_id: int,
    station_id: int,
    start_datetime: Optional[datetime],
    end_datetime: Optional[datetime],
    size: int,
    first_row: int,
    descending: bool,
) -> Optional[TransportUserTrainStationDetails]:
    return (
        select_transport_user_train_station_by_user_id_and_station_id_fetchone(
            conn,
            user_id,
            station_id,
            start_datetime,
            end_datetime,
            size,
            first_row,
            descending,
        )
    )


def get_transport_user_station_details_by_crs(
    conn: Connection,
    user_id: int,
    station_crs: str,
    start_datetime: Optional[datetime],
    end_datetime: Optional[datetime],
    size: int,
    first_row: int,
    descending: bool,
) -> Optional[TransportUserTrainStationDetails]:
    return (
        select_transport_user_train_station_by_user_id_and_station_crs_fetchone(
            conn,
            user_id,
            station_crs,
            start_datetime,
            end_datetime,
            size,
            first_row,
            descending,
        )
    )


def get_transport_user_station_summary_page(
    conn: Connection,
    user_id: int,
    start_datetime: Optional[datetime],
    end_datetime: Optional[datetime],
    page: int,
    size: int,
    descending: bool,
    request: Request,
) -> Page[TransportUserTrainStationSummary]:
    return get_paginated_results(
        lambda: select_transport_user_train_station_count_fetchone(
            conn, user_id, start_datetime, end_datetime
        ),
        lambda rows_to_return, first_row: select_transport_user_train_stations_user_id_order_visits_fetchall(
            conn,
            user_id,
            start_datetime,
            end_datetime,
            first_row,
            rows_to_return,
            descending,
        ),
        size,
        page,
        request,
    )

from datetime import datetime
from typing import Optional

from api.api.pagination import Page, get_paginated_results
from api.db.functions.select.train.user.station import (
    select_transport_user_train_station_count_fetchone,
    select_transport_user_train_stations_user_id_order_visits_fetchall,
)
from api.db.types.train.user.operator import TransportUserTrainOperatorSummary
from fastapi import Request
from psycopg import Connection


def get_transport_user_operator_summary_page(
    conn: Connection,
    user_id: int,
    start_datetime: Optional[datetime],
    end_datetime: Optional[datetime],
    page: int,
    size: int,
    descending: bool,
    request: Request,
) -> Page[TransportUserTrainOperatorSummary]:
    return get_paginated_results(
        lambda: select_transport_user_train_station_count_fetchone(
            conn, user_id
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

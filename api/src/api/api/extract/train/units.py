from datetime import datetime
from typing import Optional

from fastapi import Request
from psycopg import Connection

from api.api.pagination import Page, get_paginated_results
from api.db.functions.select.train.user.units import (
    select_transport_user_train_unit_by_user_id_and_unit_no_fetchone,
    select_transport_user_train_unit_by_user_id_order_count_fetchall,
    select_transport_user_train_unit_count_by_user_id_fetchone,
)
from api.db.types.train.user.vehicle import (
    TransportUserTrainUnitDetails,
    TransportUserTrainUnitSummary,
)


def get_transport_user_unit_details(
    conn: Connection,
    user_id: int,
    unit_number: int,
    start_datetime: Optional[datetime],
    end_datetime: Optional[datetime],
    size: int,
    first_row: int,
    descending: bool,
) -> Optional[TransportUserTrainUnitDetails]:
    return select_transport_user_train_unit_by_user_id_and_unit_no_fetchone(
        conn,
        user_id,
        unit_number,
        start_datetime,
        end_datetime,
        size,
        first_row,
        descending,
    )


def get_transport_user_unit_summary_page(
    conn: Connection,
    user_id: int,
    start_datetime: Optional[datetime],
    end_datetime: Optional[datetime],
    page: int,
    size: int,
    descending: bool,
    request: Request,
) -> Page[TransportUserTrainUnitSummary]:
    return get_paginated_results(
        lambda: select_transport_user_train_unit_count_by_user_id_fetchone(
            conn, user_id, start_datetime, end_datetime
        ),
        lambda rows_to_return, first_row: select_transport_user_train_unit_by_user_id_order_count_fetchall(
            conn,
            user_id,
            start_datetime,
            end_datetime,
            rows_to_return,
            first_row,
            descending,
        ),
        size,
        page,
        request,
    )

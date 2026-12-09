from datetime import datetime
from typing import Optional

from fastapi import Request
from psycopg import Connection

from api.api.pagination import Page, get_paginated_results
from api.db.functions.select.train.user.operator import (
    select_transport_user_train_operator_by_user_id_order_count_fetchall,
    select_transport_user_train_operator_by_user_id_and_operator_id_fetchone,
    select_transport_user_train_operator_count_fetchone,
)
from api.db.types.train.user.operator import (
    TransportUserTrainOperatorDetails,
    TransportUserTrainOperatorSummary,
)


def get_transport_user_operator_details(
    conn: Connection,
    user_id: int,
    operator_id: int,
    start_datetime: Optional[datetime],
    end_datetime: Optional[datetime],
    size: int,
    first_row: int,
    descending: bool,
) -> Optional[TransportUserTrainOperatorDetails]:
    return select_transport_user_train_operator_by_user_id_and_operator_id_fetchone(
        conn,
        user_id,
        operator_id,
        start_datetime,
        end_datetime,
        size,
        first_row,
        descending,
    )


def get_transport_user_operator_summary_page(
    conn: Connection,
    user_id: int,
    by_brands: bool,
    start_datetime: Optional[datetime],
    end_datetime: Optional[datetime],
    page: int,
    size: int,
    descending: bool,
    request: Request,
) -> Page[TransportUserTrainOperatorSummary]:
    return get_paginated_results(
        lambda: select_transport_user_train_operator_count_fetchone(
            conn, user_id, by_brands, start_datetime, end_datetime
        ),
        lambda rows_to_return, first_row: select_transport_user_train_operator_by_user_id_order_count_fetchall(
            conn,
            user_id,
            by_brands,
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

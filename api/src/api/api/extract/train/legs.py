from datetime import datetime
from typing import Optional

from fastapi import Request
from psycopg import Connection

from api.api.pagination import Page, get_paginated_results
from api.db.functions.select.train.user.leg import (
    select_transport_user_train_legs_by_user_id_count_fetchone,
    select_transport_user_train_legs_by_user_id_fetchall,
)
from api.db.types.train.leg import TrainLegSummary


def get_user_train_legs_in_range(
    conn: Connection,
    user_id: int,
    page_size: int,
    page_no: int,
    start_datetime: Optional[datetime],
    end_datetime: Optional[datetime],
    descending: bool,
    request: Request,
) -> Page[TrainLegSummary]:
    return get_paginated_results(
        lambda: select_transport_user_train_legs_by_user_id_count_fetchone(
            conn, user_id, start_datetime, end_datetime
        ),
        lambda rows_to_return, first_row: select_transport_user_train_legs_by_user_id_fetchall(
            conn,
            user_id,
            rows_to_return,
            first_row,
            start_datetime,
            end_datetime,
            descending,
        ),
        page_size,
        page_no,
        request,
    )

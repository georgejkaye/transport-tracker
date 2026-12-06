from datetime import datetime
from typing import Callable, Optional

from fastapi import Request
from psycopg import Connection

from api.api.pagination import Page, get_paginated_results
from api.db.functions.select.bus.user.leg import (
    select_bus_leg_count_user_fetchone,
    select_bus_leg_summaries_user_datetime_order_date_fetchall,
    select_bus_leg_summaries_user_end_datetime_order_date_fetchall,
    select_bus_leg_summaries_user_order_date_fetchall,
    select_bus_leg_summaries_user_start_datetime_order_date_fetchall,
)
from api.db.types.bus.user.leg import BusLegSummary


def get_bus_leg_summaries_page(
    request: Request,
    conn: Connection,
    user_id: int,
    start_datetime: Optional[datetime],
    end_datetime: Optional[datetime],
    page_size: int,
    page_no: int,
    descending: bool,
) -> Optional[Page[BusLegSummary]]:
    return get_paginated_results(
        lambda: select_bus_leg_count_user_fetchone(
            conn, user_id, start_datetime, end_datetime
        ),
        _get_bus_legs_callable(
            conn, user_id, start_datetime, end_datetime, descending
        ),
        page_size,
        page_no,
        request,
    )


def _get_bus_legs_callable(
    conn: Connection,
    user_id: int,
    start_datetime: Optional[datetime],
    end_datetime: Optional[datetime],
    descending: bool,
) -> Callable[[int, int], list[BusLegSummary]]:
    if start_datetime is not None and end_datetime is not None:
        return lambda rows_to_return, first_row: select_bus_leg_summaries_user_datetime_order_date_fetchall(
            conn,
            user_id,
            start_datetime,
            end_datetime,
            first_row,
            rows_to_return,
            descending,
        )
    if start_datetime is not None:
        return lambda rows_to_return, first_row: select_bus_leg_summaries_user_start_datetime_order_date_fetchall(
            conn, user_id, start_datetime, first_row, rows_to_return, descending
        )
    if end_datetime is not None:
        return lambda rows_to_return, first_row: select_bus_leg_summaries_user_end_datetime_order_date_fetchall(
            conn, user_id, end_datetime, first_row, rows_to_return, descending
        )
    return lambda rows_to_return, first_row: select_bus_leg_summaries_user_order_date_fetchall(
        conn, user_id, first_row, rows_to_return, descending
    )

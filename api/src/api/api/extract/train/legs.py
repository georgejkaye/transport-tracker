from datetime import datetime
from typing import Callable, Optional

from psycopg import Connection

from api.api.pagination import Page, get_paginated_results
from api.db.functions.select.train.user.leg import (
    select_transport_user_train_legs_by_user_id_asc_fetchall,
    select_transport_user_train_legs_by_user_id_count_fetchone,
    select_transport_user_train_legs_by_user_id_desc_fetchall,
)
from api.db.types.user.train.leg import TransportUserTrainLegOutData


def get_user_train_leg_count_in_range(
    conn: Connection,
    user_id: int,
    start_date: Optional[datetime],
    end_date: Optional[datetime],
) -> int:
    result = select_transport_user_train_legs_by_user_id_count_fetchone(
        conn, user_id, start_date, end_date
    )
    if result is None:
        raise RuntimeError("Could not get train leg count")
    return result.count


def get_user_train_legs_in_range(
    conn: Connection,
    user_id: int,
    page_size: int,
    page_no: int,
    start_date: Optional[datetime],
    end_date: Optional[datetime],
    descending: bool,
) -> Optional[Page[TransportUserTrainLegOutData]]:
    return get_paginated_results(
        lambda: get_user_train_leg_count_in_range(
            conn, user_id, start_date, end_date
        ),
        _get_leg_result_callable(
            conn, user_id, start_date, end_date, descending
        ),
        page_size,
        page_no,
    )


def _get_leg_result_callable(
    conn: Connection,
    user_id: int,
    start_date: Optional[datetime],
    end_date: Optional[datetime],
    descending: bool,
) -> Callable[[int, int], list[TransportUserTrainLegOutData]]:
    if descending:
        return lambda rows_to_return, first_row: select_transport_user_train_legs_by_user_id_desc_fetchall(
            conn,
            user_id,
            rows_to_return,
            first_row,
            start_date,
            end_date,
        )
    return lambda rows_to_return, first_row: select_transport_user_train_legs_by_user_id_asc_fetchall(
        conn,
        user_id,
        rows_to_return,
        first_row,
        start_date,
        end_date,
    )

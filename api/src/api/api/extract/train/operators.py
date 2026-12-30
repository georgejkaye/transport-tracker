from api.db.functions.select.train.operator import (
    select_train_operator_count_fetchone,
    select_train_operator_summaries_fetchall,
)
from api.db.types.train.operator import TrainOperatorSummary
from fastapi import Request
from psycopg import Connection

from api.api.pagination import Page, get_paginated_results


def get_operator_summary_page(
    conn: Connection,
    include_historic: bool,
    page: int,
    size: int,
    request: Request,
) -> Page[TrainOperatorSummary]:
    return get_paginated_results(
        lambda: select_train_operator_count_fetchone(conn, include_historic),
        lambda rows_to_return, first_row: select_train_operator_summaries_fetchall(
            conn,
            include_historic,
            rows_to_return,
            first_row,
        ),
        size,
        page,
        request,
    )

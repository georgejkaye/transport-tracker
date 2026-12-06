from datetime import datetime
from typing import Optional

from fastapi import APIRouter, HTTPException, Request

from api.api.extract.train.operators import (
    get_transport_user_operator_summary_page,
)
from api.api.lifespan import get_db_connection
from api.api.pagination import Page
from api.db.functions.select.train.user.operator import (
    select_transport_user_train_operator_by_user_id_and_operator_id_fetchone,
)
from api.db.types.train.user.operator import (
    TransportUserTrainOperatorDetails,
    TransportUserTrainOperatorSummary,
)

router = APIRouter(prefix="/operators", tags=["users/train/operators"])


@router.get("/", summary="Get all operator data for a user")
def get_user_operators(
    request: Request,
    user_id: int,
    by_brands: bool = True,
    search_start: Optional[datetime] = None,
    search_end: Optional[datetime] = None,
    page: int = 1,
    size: int = 10,
    descending: bool = True,
) -> Page[TransportUserTrainOperatorSummary]:
    return get_transport_user_operator_summary_page(
        get_db_connection(),
        user_id,
        by_brands,
        search_start,
        search_end,
        page,
        size,
        descending,
        request,
    )


@router.get(
    "/years/{year}", summary="Get all operator data for a user in a given year"
)
def get_user_operators_by_year(
    request: Request,
    user_id: int,
    year: int,
    by_brands: bool = True,
    page: int = 1,
    size: int = 10,
    descending: bool = True,
) -> Page[TransportUserTrainOperatorSummary]:
    return get_transport_user_operator_summary_page(
        get_db_connection(),
        user_id,
        by_brands,
        datetime(year, 1, 1),
        datetime(year, 12, 31),
        page,
        size,
        descending,
        request,
    )


@router.get("/{operator_id}", summary="Get operator data for a user")
def get_user_operator(
    user_id: int,
    operator_id: int,
    search_start: Optional[datetime] = None,
    search_end: Optional[datetime] = None,
) -> Optional[TransportUserTrainOperatorDetails]:
    operator = select_transport_user_train_operator_by_user_id_and_operator_id_fetchone(
        get_db_connection(),
        user_id,
        operator_id,
        search_start,
        search_end,
    )
    if operator is None:
        raise HTTPException(
            404,
            f"Could not get operator id {operator_id} for user id {user_id}",
        )
    return operator


@router.get(
    "/{operator_id}/years/{year}",
    summary="Get operator data for a user in a given year",
)
def get_user_operator_by_year(
    user_id: int, operator_id: int, year: int
) -> Optional[TransportUserTrainOperatorDetails]:
    operator = select_transport_user_train_operator_by_user_id_and_operator_id_fetchone(
        get_db_connection(),
        user_id,
        operator_id,
        datetime(year, 1, 1),
        datetime(year + 1, 1, 1),
    )
    if operator is None:
        raise HTTPException(
            404,
            f"Could not get operator id {operator_id} for user id {user_id}",
        )
    return operator

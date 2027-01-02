from dataclasses import dataclass
from datetime import datetime, timedelta
from decimal import Decimal
from typing import Optional

from api.db.functions.select.train.user.units import (
    select_transport_user_units_by_user_id_and_operator_fetchall,
)
from api.db.types.train.stock import TrainVehicleReference
from fastapi import APIRouter, HTTPException, Request

from api.api.extract.train.users.operators import (
    get_transport_user_operator_details,
    get_transport_user_operator_summary_page,
)
from api.api.lifespan import get_db_connection
from api.api.pagination import Page, create_page, get_first_row
from api.db.types.train.user.operator import (
    TransportUserTrainOperatorLegSummary,
    TransportUserTrainOperatorSummary,
)


@dataclass
class TransportUserTrainOperatorDetails:
    train_operator_id: int
    code: str
    name: str
    count: int
    duration: timedelta
    distance: Decimal
    delay: int
    legs: Page[TransportUserTrainOperatorLegSummary]


router = APIRouter(prefix="/operators", tags=["users/train/operators"])


@router.get("/", summary="Get all operator data for a user")
def get_user_operators(
    request: Request,
    user_id: int,
    by_brands: bool = True,
    from_: Optional[datetime] = None,
    to: Optional[datetime] = None,
    page: int = 1,
    size: int = 10,
    descending: bool = True,
) -> Page[TransportUserTrainOperatorSummary]:
    return get_transport_user_operator_summary_page(
        get_db_connection(),
        user_id,
        by_brands,
        from_,
        to,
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
        datetime(year + 1, 1, 1),
        page,
        size,
        descending,
        request,
    )


@router.get("/{operator_id}", summary="Get operator data for a user")
def get_user_operator(
    request: Request,
    user_id: int,
    operator_id: int,
    from_: Optional[datetime] = None,
    to: Optional[datetime] = None,
    page: int = 1,
    size: int = 10,
    descending: bool = True,
) -> TransportUserTrainOperatorDetails:
    first_row = get_first_row(size, page)
    operator = get_transport_user_operator_details(
        get_db_connection(),
        user_id,
        operator_id,
        from_,
        to,
        size,
        first_row,
        descending,
    )
    if operator is None:
        raise HTTPException(
            404,
            f"Could not get operator id {operator_id} for user id {user_id}",
        )
    return TransportUserTrainOperatorDetails(
        operator.train_operator_id,
        operator.code,
        operator.name,
        operator.count,
        operator.duration,
        operator.distance,
        operator.delay,
        create_page(operator.legs or [], operator.count, size, page, request),
    )


@router.get(
    "/{operator_id}/years/{year}",
    summary="Get operator data for a user in a given year",
)
def get_user_operator_by_year(
    request: Request,
    user_id: int,
    operator_id: int,
    year: int,
    page: int = 1,
    size: int = 10,
    descending: bool = True,
) -> TransportUserTrainOperatorDetails:
    first_row = get_first_row(size, page)
    operator = get_transport_user_operator_details(
        get_db_connection(),
        user_id,
        operator_id,
        datetime(year, 1, 1),
        datetime(year + 1, 1, 1),
        size,
        first_row,
        descending,
    )
    if operator is None:
        raise HTTPException(
            404,
            f"Could not get operator id {operator_id} for user id {user_id}",
        )
    return TransportUserTrainOperatorDetails(
        operator.train_operator_id,
        operator.code,
        operator.name,
        operator.count,
        operator.duration,
        operator.distance,
        operator.delay,
        create_page(operator.legs or [], operator.count, size, page, request),
    )


@router.get(
    "/{operator_id}/vehicles",
    summary="Get operator vehicles a user has travelled on",
)
async def get_user_operator_vehicles(
    user_id: int, operator_id: int
) -> list[TrainVehicleReference]:
    return select_transport_user_units_by_user_id_and_operator_fetchall(
        get_db_connection(), user_id, operator_id
    )

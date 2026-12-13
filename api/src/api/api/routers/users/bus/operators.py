from dataclasses import dataclass
from datetime import datetime, timedelta
from typing import Optional

from fastapi import APIRouter, HTTPException, Request

from api.api.extract.bus.operators import (
    get_transport_user_bus_operator_details,
    get_transport_user_bus_operator_summary_page,
)
from api.api.lifespan import get_db_connection
from api.api.pagination import Page, create_page, get_first_row
from api.db.types.bus.user.operator import (
    TransportUserBusOperatorLegSummary,
    TransportUserBusOperatorSummary,
)


@dataclass
class TransportUserBusOperatorDetails:
    bus_operator_id: int
    name: str
    national_operator_code: str
    count: int
    duration: timedelta
    legs: Page[TransportUserBusOperatorLegSummary]


router = APIRouter(prefix="/operators", tags=["users/bus/operators"])


@router.get("/", summary="Get all bus operator data for a user")
def get_user_bus_operators(
    request: Request,
    user_id: int,
    from_: Optional[datetime] = None,
    to: Optional[datetime] = None,
    page: int = 1,
    size: int = 10,
    descending: bool = True,
) -> Page[TransportUserBusOperatorSummary]:
    return get_transport_user_bus_operator_summary_page(
        get_db_connection(),
        user_id,
        from_,
        to,
        page,
        size,
        descending,
        request,
    )


@router.get(
    "/years/{year}",
    summary="Get all bus operator data for a user in a given year",
)
def get_user_bus_operators_by_year(
    request: Request,
    user_id: int,
    year: int,
    page: int = 1,
    size: int = 10,
    descending: bool = True,
) -> Page[TransportUserBusOperatorSummary]:
    return get_transport_user_bus_operator_summary_page(
        get_db_connection(),
        user_id,
        datetime(year, 1, 1),
        datetime(year + 1, 1, 1),
        page,
        size,
        descending,
        request,
    )


@router.get("/{operator_id}", summary="Get bus operator data for a user")
def get_user_bus_operator(
    request: Request,
    user_id: int,
    operator_id: int,
    from_: Optional[datetime] = None,
    to: Optional[datetime] = None,
    page: int = 1,
    size: int = 10,
    descending: bool = True,
) -> TransportUserBusOperatorDetails:
    first_row = get_first_row(size, page)
    operator = get_transport_user_bus_operator_details(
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
            f"Could not get bus operator id {operator_id} for user id {user_id}",
        )
    return TransportUserBusOperatorDetails(
        operator.bus_operator_id,
        operator.name,
        operator.national_operator_code,
        operator.count,
        operator.duration,
        create_page(operator.legs, operator.count, size, page, request),
    )


@router.get(
    "/{operator_id}/years/{year}",
    summary="Get bus operator data for a user in a given year",
)
def get_user_bus_operator_by_year(
    request: Request,
    user_id: int,
    operator_id: int,
    year: int,
    page: int = 1,
    size: int = 10,
    descending: bool = True,
) -> TransportUserBusOperatorDetails:
    first_row = get_first_row(size, page)
    operator = get_transport_user_bus_operator_details(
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
            f"Could not get bus operator id {operator_id} for user id {user_id}",
        )
    return TransportUserBusOperatorDetails(
        operator.bus_operator_id,
        operator.name,
        operator.national_operator_code,
        operator.count,
        operator.duration,
        create_page(operator.legs, operator.count, size, page, request),
    )

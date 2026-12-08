from datetime import datetime
from typing import Optional

from fastapi import APIRouter, HTTPException, Request

from api.api.extract.bus.legs import get_bus_leg_summaries_page
from api.api.lifespan import get_db_connection
from api.api.pagination import Page
from api.db.functions.select.bus.user.leg import (
    select_bus_leg_details_user_leg_id_fetchone,
)
from api.db.types.bus.user.leg import BusLegDetails, BusLegSummary

router = APIRouter(prefix="/legs", tags=["users/bus/legs"])


@router.get("", summary="Get details of all bus legs for a user")
async def get_legs(
    request: Request,
    user_id: int,
    page_size: int = 10,
    page_no: int = 1,
    start_datetime: Optional[datetime] = None,
    end_datetime: Optional[datetime] = None,
    descending: bool = True,
) -> Page[BusLegSummary]:
    return get_bus_leg_summaries_page(
        request,
        get_db_connection(),
        user_id,
        start_datetime,
        end_datetime,
        page_size,
        page_no,
        descending,
    )


@router.get(
    "/years/{year}", summary="Get details of all bus legs for a user in a year"
)
async def get_legs_by_year(
    request: Request,
    user_id: int,
    year: int,
    page_size: int = 10,
    page_no: int = 0,
    descending: bool = True,
) -> Page[BusLegSummary]:
    return get_bus_leg_summaries_page(
        request,
        get_db_connection(),
        user_id,
        datetime(year, 1, 1, 0, 0, 0),
        datetime(year + 1, 1, 1, 0, 0, 0),
        page_size,
        page_no,
        descending,
    )


@router.get("/{leg_id}", summary="Get details of a bus leg for a user")
async def get_leg_by_id(user_id: int, leg_id: int) -> BusLegDetails:
    leg = select_bus_leg_details_user_leg_id_fetchone(
        get_db_connection(), user_id, leg_id
    )
    if leg is None:
        raise HTTPException(404, "Could not find leg or user")
    return leg

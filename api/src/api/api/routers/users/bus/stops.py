from datetime import datetime
from typing import Optional

from fastapi import APIRouter, HTTPException, Request

from api.api.extract.bus.stops import (
    TransportUserBusStopDetails,
    get_bus_stop_details_page_by_atco,
    get_bus_stop_details_page_by_stop_id,
    get_bus_stop_summary_page,
)
from api.api.lifespan import get_db_connection
from api.api.pagination import Page
from api.db.types.bus.user.stop import TransportUserBusStopSummary

router = APIRouter(prefix="/stops", tags=["users/bus/stops"])


@router.get("/", summary="Get details of all bus stops for a user")
async def get_bus_stops(
    request: Request,
    user_id: int,
    from_: Optional[datetime] = None,
    to: Optional[datetime] = None,
    page: int = 1,
    size: int = 10,
) -> Page[TransportUserBusStopSummary]:
    return get_bus_stop_summary_page(
        get_db_connection(), user_id, from_, to, page, size, request
    )


@router.get("/years/{year}", summary="Get bus stops for a user in a year")
async def get_bus_stops_by_year(
    request: Request,
    user_id: int,
    year: int,
    page: int = 1,
    size: int = 10,
) -> Page[TransportUserBusStopSummary]:
    return get_bus_stop_summary_page(
        get_db_connection(),
        user_id,
        datetime(year, 1, 1),
        datetime(year + 1, 1, 1),
        page,
        size,
        request,
    )


@router.get("/{stop_id}", summary="Get details of a bus stop for a user")
async def get_bus_stop(
    request: Request,
    user_id: int,
    stop_id: int,
    page: int = 1,
    size: int = 10,
) -> TransportUserBusStopDetails:
    stop = get_bus_stop_details_page_by_stop_id(
        get_db_connection(), user_id, stop_id, page, size, request
    )
    if stop is None:
        raise HTTPException(404, "Could not find user or stop")
    return stop


@router.get("/atco/{atco}", summary="Get details of a bus stop for a user")
async def get_bus_stop_by_atco(
    request: Request,
    user_id: int,
    atco: str,
    page: int = 1,
    size: int = 10,
) -> TransportUserBusStopDetails:
    stop = get_bus_stop_details_page_by_atco(
        get_db_connection(), user_id, atco, page, size, request
    )
    if stop is None:
        raise HTTPException(404, "Could not find user or stop")
    return stop

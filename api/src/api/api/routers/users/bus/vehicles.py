from datetime import datetime
from typing import Optional

from fastapi import APIRouter, HTTPException, Request

from api.api.extract.bus.vehicles import (
    TransportUserBusVehicleDetails,
    get_bus_vehicle_details_page,
    get_bus_vehicle_summary_page,
)
from api.api.lifespan import get_db_connection
from api.api.pagination import Page
from api.db.types.bus.user.vehicle import BusVehicleUserSummary

router = APIRouter(prefix="/vehicles", tags=["users/bus/vehicles"])


@router.get("/", summary="Get bus vehicles for a user")
async def get_vehicles_for_user(
    request: Request,
    user_id: int,
    from_: Optional[datetime] = None,
    to: Optional[datetime] = None,
    page: int = 1,
    size: int = 10,
) -> Page[BusVehicleUserSummary]:
    return get_bus_vehicle_summary_page(
        get_db_connection(), user_id, from_, to, page, size, request
    )


@router.get("/years/{year}", summary="Get bus vehicles for a user in a year")
async def get_vehicles_for_user_by_year(
    request: Request,
    user_id: int,
    year: int,
    page: int = 1,
    size: int = 10,
) -> Page[BusVehicleUserSummary]:
    return get_bus_vehicle_summary_page(
        get_db_connection(),
        user_id,
        datetime(year, 1, 1),
        datetime(year + 1, 1, 1),
        page,
        size,
        request,
    )


@router.get("/{vehicle_id}", summary="Get bus vehicle for a user")
async def get_vehicle_for_user(
    request: Request,
    user_id: int,
    vehicle_id: int,
    page: int = 1,
    size: int = 10,
) -> TransportUserBusVehicleDetails:
    vehicle = get_bus_vehicle_details_page(
        get_db_connection(),
        user_id,
        vehicle_id,
        None,
        None,
        page,
        size,
        request,
    )
    if vehicle is None:
        raise HTTPException(404, "Could not find user or vehicle")
    return vehicle


@router.get(
    "/{vehicle_id}/years/{year}",
    summary="Get bus vehicle for a user in a year",
)
async def get_vehicle_for_user_by_year(
    request: Request,
    user_id: int,
    vehicle_id: int,
    year: int,
    page: int = 1,
    size: int = 10,
) -> TransportUserBusVehicleDetails:
    vehicle = get_bus_vehicle_details_page(
        get_db_connection(),
        user_id,
        vehicle_id,
        datetime(year, 1, 1),
        datetime(year + 1, 1, 1),
        page,
        size,
        request,
    )
    if vehicle is None:
        raise HTTPException(404, "Could not find user or vehicle in year")
    return vehicle

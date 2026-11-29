from datetime import datetime
from typing import Optional

from fastapi import APIRouter, HTTPException
from fastapi.responses import HTMLResponse

from api.api.extract.train.legs import get_user_train_legs_in_range
from api.api.lifespan import (
    get_db_connection,
    get_network,
    get_train_operator_brand_colour,
)
from api.api.pagination import Page
from api.db.functions.select.train.leg import (
    select_train_leg_by_id_fetchone,
    select_train_leg_points_by_leg_id_fetchone,
    select_train_leg_points_by_leg_ids_fetchall,
    select_train_leg_points_by_user_id_fetchall,
)
from api.db.types.train.leg import TrainLegOutData
from api.db.types.user.train.leg import TransportUserTrainLegOutData
from api.network.classes import TrainLegGeometry
from api.network.map import (
    get_leg_map_page_by_leg_id,
    get_train_leg_geometries_for_leg_points,
    get_train_leg_geometry_for_leg_points,
)

router = APIRouter(prefix="/legs", tags=["users/train/legs"])


@router.get("", summary="Get user train legs across a time period")
async def get_user_legs_by_time_period(
    user_id: int,
    page_size: int = 10,
    page_no: int = 0,
    start_date: Optional[datetime] = None,
    end_date: Optional[datetime] = None,
    descending: bool = True,
) -> Page[TransportUserTrainLegOutData]:
    page = get_user_train_legs_in_range(
        get_db_connection(),
        user_id,
        page_size,
        page_no,
        start_date,
        end_date,
        descending,
    )
    if page is None:
        raise HTTPException(
            404, f"Could not get page {page_no} for user {user_id}"
        )
    return page


@router.get("/years/{year}", summary="Get user train legs across a year")
async def get_user_legs_by_year(
    user_id: int,
    year: int,
    page_size: int = 10,
    page_no: int = 0,
    descending: bool = True,
) -> Page[TransportUserTrainLegOutData]:
    page = get_user_train_legs_in_range(
        get_db_connection(),
        user_id,
        page_size,
        page_no,
        datetime(year, 1, 1),
        datetime(year + 1, 1, 1),
        descending,
    )
    if page is None:
        raise HTTPException(
            404, f"Could not get page {page_no} for user {user_id}"
        )
    return page


@router.get("/geometries", summary="Get train leg geometries for user")
async def get_train_geometries_for_user(
    user_id: int, start_date: datetime, end_date: datetime
) -> list[TrainLegGeometry]:
    legs = select_train_leg_points_by_user_id_fetchall(
        get_db_connection(), user_id, start_date, end_date
    )
    return get_train_leg_geometries_for_leg_points(get_network(), legs)


@router.get(
    "/geometries/years/{year}",
    summary="Get train leg geometries for user in a year",
)
async def get_train_geometries_for_user_year(
    user_id: int, year: int
) -> list[TrainLegGeometry]:
    legs = select_train_leg_points_by_user_id_fetchall(
        get_db_connection(),
        user_id,
        datetime(year, 1, 1),
        datetime(year + 1, 1, 1),
    )
    return get_train_leg_geometries_for_leg_points(get_network(), legs)


@router.get("/{leg_id}", summary="Get train leg with id")
async def get_leg(user_id: int, leg_id: int) -> TrainLegOutData:
    leg = select_train_leg_by_id_fetchone(get_db_connection(), leg_id)
    if leg is None:
        raise HTTPException(404, f"Could not find leg id {leg_id}")
    return leg


@router.get("/geometries/{leg_id}", summary="Get geometries for leg")
async def get_geometries_for_leg(user_id: int, leg_id: int) -> TrainLegGeometry:
    leg_points = select_train_leg_points_by_leg_id_fetchone(
        get_db_connection(), leg_id
    )
    if leg_points is None:
        raise HTTPException(404, f"Could not find train leg id {leg_id}")
    train_leg_geometry = get_train_leg_geometry_for_leg_points(
        get_network(), leg_points
    )
    if train_leg_geometry is None:
        raise HTTPException(404, f"Could not find geometry for leg id {leg_id}")
    return train_leg_geometry


@router.get("/geometries", summary="Get geometries for legs")
async def get_geometries_for_legs(
    user_id: int,
    train_leg_ids: list[int],
) -> list[TrainLegGeometry]:
    legs = select_train_leg_points_by_leg_ids_fetchall(
        get_db_connection(), train_leg_ids
    )
    return get_train_leg_geometries_for_leg_points(get_network(), legs)


@router.get(
    "/maps/{leg_id}",
    summary="Get a map for a particular train leg",
    response_class=HTMLResponse,
)
async def get_map_by_train_leg(user_id: int, leg_id: int) -> str:
    return get_leg_map_page_by_leg_id(
        get_db_connection(),
        get_network(),
        leg_id,
        get_train_operator_brand_colour,
    )

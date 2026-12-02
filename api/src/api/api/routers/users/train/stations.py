from datetime import datetime
from typing import Optional

from api.api.extract.train.stations import (
    get_transport_user_station_summary_page,
)
from api.api.pagination import Page
from fastapi import APIRouter, HTTPException, Request

from api.api.lifespan import get_db_connection
from api.db.functions.select.train.user.station import (
    select_transport_user_train_station_by_user_id_and_station_crs_fetchone,
    select_transport_user_train_station_by_user_id_and_station_id_fetchone,
)
from api.db.types.train.user.station import (
    TransportUserTrainStationDetails,
    TransportUserTrainStationSummary,
)

router = APIRouter(prefix="/stations", tags=["users/train/stations"])


@router.get("", summary="Get train station data for a user")
async def get_train_stations(
    request: Request,
    user_id: int,
    start_datetime: Optional[datetime],
    end_datetime: Optional[datetime],
    page: int = 1,
    size: int = 10,
    descending: bool = True,
) -> Page[TransportUserTrainStationSummary]:
    return get_transport_user_station_summary_page(
        get_db_connection(),
        user_id,
        start_datetime,
        end_datetime,
        page,
        size,
        descending,
        request,
    )


@router.get(
    "/years/{year}", summary="Get train station data for a user in a given year"
)
async def get_train_stations_by_year(
    user_id: int,
    year: int,
    request: Request,
    page: int = 1,
    size: int = 10,
    descending: bool = True,
) -> Page[TransportUserTrainStationSummary]:
    return get_transport_user_station_summary_page(
        get_db_connection(),
        user_id,
        datetime(year, 1, 1),
        datetime(year + 1, 1, 1),
        page,
        size,
        descending,
        request,
    )


@router.get(
    "/{station_id}",
    summary="Get train station data for a user and a particular station",
)
async def get_train_station(
    user_id: int,
    station_id: int,
    search_start: Optional[datetime] = None,
    search_end: Optional[datetime] = None,
) -> TransportUserTrainStationDetails:
    station = (
        select_transport_user_train_station_by_user_id_and_station_id_fetchone(
            get_db_connection(), user_id, station_id, search_start, search_end
        )
    )
    if station is None:
        raise HTTPException(
            status_code=404,
            detail=f"Train station id {station_id} not found",
        )
    return station


@router.get(
    "/{station_id}/years/{year}",
    summary="Get train station data for a user and a particular station",
)
async def get_train_station_by_year(
    user_id: int, station_id: int, year: int
) -> TransportUserTrainStationDetails:
    station = (
        select_transport_user_train_station_by_user_id_and_station_id_fetchone(
            get_db_connection(),
            user_id,
            station_id,
            datetime(year, 1, 1),
            datetime(year + 1, 1, 1),
        )
    )
    if station is None:
        raise HTTPException(
            status_code=404,
            detail=f"Train station id {station_id} not found",
        )
    return station


@router.get("/crs/{station_crs}", summary="Get train station")
async def get_train_station_by_crs(
    user_id: int,
    station_crs: str,
    search_start: Optional[datetime] = None,
    search_end: Optional[datetime] = None,
) -> TransportUserTrainStationDetails:
    station = (
        select_transport_user_train_station_by_user_id_and_station_crs_fetchone(
            get_db_connection(), user_id, station_crs, search_start, search_end
        )
    )
    if station is None:
        raise HTTPException(status_code=404, detail="Station not found")
    return station


@router.get(
    "/crs/{station_crs}/years/{year}",
    summary="Get train station data for a user in a given year",
)
async def get_train_station_by_crs_and_year(
    user_id: int, station_crs: str, year: int
) -> TransportUserTrainStationDetails:
    station = (
        select_transport_user_train_station_by_user_id_and_station_crs_fetchone(
            get_db_connection(),
            user_id,
            station_crs,
            datetime(year, 1, 1),
            datetime(year + 1, 1, 1),
        )
    )
    if station is None:
        raise HTTPException(status_code=404, detail="Station not found")
    return station

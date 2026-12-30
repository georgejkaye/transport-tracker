from dataclasses import dataclass
from datetime import datetime
from typing import Optional

from fastapi import APIRouter, HTTPException, Request

from api.api.extract.train.stations import (
    get_transport_user_station_details_by_crs,
    get_transport_user_station_details_by_id,
    get_transport_user_station_summary_page,
)
from api.api.lifespan import get_db_connection
from api.api.pagination import Page, create_page, get_first_row
from api.db.types.train.operator import (
    TrainBrandReference,
    TrainOperatorReference,
)
from api.db.types.train.user.station import (
    TransportUserTrainStationLegSummary,
    TransportUserTrainStationSummary,
)


@dataclass
class TransportUserTrainStationDetails:
    station_id: int
    station_crs: str
    station_name: str
    station_operator: TrainOperatorReference
    station_brand: Optional[TrainBrandReference]
    boards: int
    alights: int
    calls: int
    station_legs: Page[TransportUserTrainStationLegSummary]


router = APIRouter(prefix="/stations", tags=["users/train/stations"])


@router.get("", summary="Get train station data for a user")
async def get_train_stations(
    request: Request,
    user_id: int,
    from_: Optional[datetime] = None,
    to: Optional[datetime] = None,
    page: int = 1,
    size: int = 10,
    descending: bool = True,
) -> Page[TransportUserTrainStationSummary]:
    return get_transport_user_station_summary_page(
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
    request: Request,
    user_id: int,
    station_id: int,
    from_: Optional[datetime] = None,
    to: Optional[datetime] = None,
    page: int = 1,
    size: int = 10,
    descending: bool = True,
) -> TransportUserTrainStationDetails:
    first_row = get_first_row(size, page)
    station = get_transport_user_station_details_by_id(
        get_db_connection(),
        user_id,
        station_id,
        from_,
        to,
        size,
        first_row,
        descending,
    )
    if station is None:
        raise HTTPException(
            status_code=404,
            detail=f"Train station id {station_id} not found",
        )
    return TransportUserTrainStationDetails(
        station.station_id,
        station.station_crs,
        station.station_name,
        station.station_operator,
        station.station_brand,
        station.boards,
        station.alights,
        station.calls,
        create_page(
            station.station_legs or [],
            station.boards + station.alights + station.calls,
            size,
            page,
            request,
        ),
    )


@router.get(
    "/{station_id}/years/{year}",
    summary="Get train station data for a user and a particular station",
)
async def get_train_station_by_year(
    request: Request,
    user_id: int,
    station_id: int,
    year: int,
    page: int = 1,
    size: int = 10,
    descending: bool = True,
) -> TransportUserTrainStationDetails:
    first_row = get_first_row(size, page)
    station = get_transport_user_station_details_by_id(
        get_db_connection(),
        user_id,
        station_id,
        datetime(year, 1, 1),
        datetime(year + 1, 1, 1),
        size,
        first_row,
        descending,
    )
    if station is None:
        raise HTTPException(
            status_code=404,
            detail=f"Train station id {station_id} not found",
        )
    return TransportUserTrainStationDetails(
        station.station_id,
        station.station_crs,
        station.station_name,
        station.station_operator,
        station.station_brand,
        station.boards,
        station.alights,
        station.calls,
        create_page(
            station.station_legs or [],
            station.boards + station.alights + station.calls,
            size,
            page,
            request,
        ),
    )


@router.get("/crs/{station_crs}", summary="Get train station")
async def get_train_station_by_crs(
    request: Request,
    user_id: int,
    station_crs: str,
    from_: Optional[datetime] = None,
    to: Optional[datetime] = None,
    page: int = 1,
    size: int = 10,
    descending: bool = True,
) -> TransportUserTrainStationDetails:
    first_row = get_first_row(size, page)
    station = get_transport_user_station_details_by_crs(
        get_db_connection(),
        user_id,
        station_crs,
        from_,
        to,
        size,
        first_row,
        descending,
    )
    if station is None:
        raise HTTPException(status_code=404, detail="Station not found")
    return TransportUserTrainStationDetails(
        station.station_id,
        station.station_crs,
        station.station_name,
        station.station_operator,
        station.station_brand,
        station.boards,
        station.alights,
        station.calls,
        create_page(
            station.station_legs or [],
            station.boards + station.alights + station.calls,
            size,
            page,
            request,
        ),
    )


@router.get(
    "/crs/{station_crs}/years/{year}",
    summary="Get train station data for a user in a given year",
)
async def get_train_station_by_crs_and_year(
    request: Request,
    user_id: int,
    station_crs: str,
    year: int,
    page: int = 1,
    size: int = 10,
    descending: bool = True,
) -> TransportUserTrainStationDetails:
    first_row = get_first_row(size, page)
    station = get_transport_user_station_details_by_crs(
        get_db_connection(),
        user_id,
        station_crs,
        datetime(year, 1, 1),
        datetime(year + 1, 1, 1),
        size,
        first_row,
        descending,
    )
    if station is None:
        raise HTTPException(status_code=404, detail="Station not found")
    return TransportUserTrainStationDetails(
        station.station_id,
        station.station_crs,
        station.station_name,
        station.station_operator,
        station.station_brand,
        station.boards,
        station.alights,
        station.calls,
        create_page(
            station.station_legs or [],
            station.boards + station.alights + station.calls,
            size,
            page,
            request,
        ),
    )

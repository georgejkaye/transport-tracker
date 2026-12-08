from datetime import datetime
from typing import Optional

from fastapi import APIRouter, HTTPException, Request

from api.api.extract.train.classes import get_transport_user_class_summary_page
from api.api.extract.train.units import get_transport_user_unit_summary_page
from api.api.lifespan import get_db_connection
from api.api.pagination import Page
from api.db.functions.select.train.user.classes import (
    select_transport_user_train_class_by_user_id_and_class_fetchone,
)
from api.db.functions.select.train.user.units import (
    select_transport_user_train_unit_by_user_id_and_unit_no_fetchone,
)
from api.db.types.train.user.vehicle import (
    TransportUserTrainClassDetails,
    TransportUserTrainClassSummary,
    TransportUserTrainUnitDetails,
    TransportUserTrainUnitSummary,
)

router = APIRouter(prefix="/vehicles", tags=["users/train/vehicles"])


@router.get("/classes", summary="Get stock class data for a user")
async def get_train_classes(
    request: Request,
    user_id: int,
    from_: Optional[datetime] = None,
    to: Optional[datetime] = None,
    page: int = 1,
    size: int = 10,
    descending: bool = True,
) -> Page[TransportUserTrainClassSummary]:
    return get_transport_user_class_summary_page(
        get_db_connection(), user_id, from_, to, page, size, descending, request
    )


@router.get(
    "/classes/years/{year}",
    summary="Get stock class data for a user in a given year",
)
async def get_train_classes_by_year(
    request: Request,
    user_id: int,
    year: int,
    page: int = 1,
    size: int = 10,
    descending: bool = True,
) -> Page[TransportUserTrainClassSummary]:
    return get_transport_user_class_summary_page(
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
    "/classes/{class_number}",
    summary="Get stock class data for a user and a particular class number",
)
async def get_train_class(
    user_id: int,
    class_number: int,
    search_start: Optional[datetime] = None,
    search_end: Optional[datetime] = None,
) -> TransportUserTrainClassDetails:
    class_data = (
        select_transport_user_train_class_by_user_id_and_class_fetchone(
            get_db_connection(), user_id, class_number, search_start, search_end
        )
    )
    if class_data is None:
        raise HTTPException(
            status_code=404,
            detail=f"Train class {class_number} not found for user {user_id}",
        )
    return class_data


@router.get(
    "/classes/{class_number}/years/{year}",
    summary="Get stock class data for a user and a particular class number in a given year",
)
async def get_train_class_by_year(
    user_id: int, class_number: int, year: int
) -> TransportUserTrainClassDetails:
    class_data = (
        select_transport_user_train_class_by_user_id_and_class_fetchone(
            get_db_connection(),
            user_id,
            class_number,
            datetime(year, 1, 1),
            datetime(year + 1, 1, 1),
        )
    )
    if class_data is None:
        raise HTTPException(
            status_code=404,
            detail=f"Train class {class_number} not found for user {user_id}",
        )
    return class_data


@router.get("/units", summary="Get stock unit data for a user")
async def get_train_units(
    request: Request,
    user_id: int,
    from_: Optional[datetime] = None,
    to: Optional[datetime] = None,
    page: int = 1,
    size: int = 10,
    descending: bool = True,
) -> Page[TransportUserTrainUnitSummary]:
    return get_transport_user_unit_summary_page(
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
    "/units/years/{year}",
    summary="Get stock unit data for a user in a given year",
)
async def get_train_units_by_year(
    request: Request,
    user_id: int,
    year: int,
    page: int = 1,
    size: int = 10,
    descending: bool = True,
) -> Page[TransportUserTrainUnitSummary]:
    return get_transport_user_unit_summary_page(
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
    "/units/{unit_number}",
    summary="Get stock unit data for a user and a particular unit number",
)
async def get_train_unit(
    user_id: int,
    unit_number: int,
    from_: Optional[datetime] = None,
    to: Optional[datetime] = None,
) -> TransportUserTrainUnitDetails:
    unit_data = (
        select_transport_user_train_unit_by_user_id_and_unit_no_fetchone(
            get_db_connection(), user_id, unit_number, from_, to
        )
    )
    if unit_data is None:
        raise HTTPException(
            status_code=404,
            detail=f"Train unit {unit_number} not found for user {user_id}",
        )
    return unit_data


@router.get(
    "/units/{unit_number}/years/{year}",
    summary="Get stock unit data for a user and a particular unit number in a given year",
)
async def get_train_unit_by_year(
    user_id: int, unit_number: int, year: int
) -> TransportUserTrainUnitDetails:
    unit_data = (
        select_transport_user_train_unit_by_user_id_and_unit_no_fetchone(
            get_db_connection(),
            user_id,
            unit_number,
            datetime(year, 1, 1),
            datetime(year + 1, 1, 1),
        )
    )
    if unit_data is None:
        raise HTTPException(
            status_code=404,
            detail=f"Train unit {unit_number} not found for user {user_id}",
        )
    return unit_data

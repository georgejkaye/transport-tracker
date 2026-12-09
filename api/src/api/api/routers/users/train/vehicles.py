from dataclasses import dataclass
from datetime import datetime, timedelta
from decimal import Decimal
from typing import Optional

from fastapi import APIRouter, HTTPException, Request

from api.api.extract.train.classes import (
    get_transport_user_class_details,
    get_transport_user_class_summary_page,
)
from api.api.extract.train.units import (
    get_transport_user_unit_details,
    get_transport_user_unit_summary_page,
)
from api.api.lifespan import get_db_connection
from api.api.pagination import Page, create_page, get_first_row
from api.db.types.train.user.vehicle import (
    TransportUserTrainClassLegOutData,
    TransportUserTrainClassSummary,
    TransportUserTrainUnitLegOutData,
    TransportUserTrainUnitSummary,
)


@dataclass
class TransportUserTrainClassDetails:
    class_no: int
    class_name: Optional[str]
    class_count: int
    distance: Optional[Decimal]
    duration: timedelta
    class_legs: Page[TransportUserTrainClassLegOutData]


@dataclass
class TransportUserTrainUnitDetails:
    unit_number: int
    unit_class: int
    unit_subclass: Optional[int]
    unit_cars: Optional[int]
    unit_count: int
    distance: Optional[Decimal]
    duration: timedelta
    unit_legs: Page[TransportUserTrainUnitLegOutData]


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
    summary="Get stock class data and paginated legs for a user and class",
)
async def get_train_class(
    request: Request,
    user_id: int,
    class_number: int,
    from_: Optional[datetime] = None,
    to: Optional[datetime] = None,
    page: int = 1,
    size: int = 10,
    descending: bool = False,
) -> TransportUserTrainClassDetails:
    first_row = get_first_row(size, page)
    class_data = get_transport_user_class_details(
        get_db_connection(),
        user_id,
        class_number,
        from_,
        to,
        size,
        first_row,
        descending,
    )
    if class_data is None:
        raise HTTPException(
            status_code=404,
            detail=f"Train class {class_number} not found for user {user_id}",
        )
    return TransportUserTrainClassDetails(
        class_data.class_no,
        class_data.class_name,
        class_data.class_count,
        class_data.distance,
        class_data.duration,
        create_page(
            class_data.class_legs or [],
            class_data.class_count,
            size,
            page,
            request,
        ),
    )


@router.get(
    "/classes/{class_number}/years/{year}",
    summary="Get stock class data and paginated legs for a user and class in a year",
)
async def get_train_class_by_year(
    request: Request,
    user_id: int,
    class_number: int,
    year: int,
    page: int = 1,
    size: int = 10,
    descending: bool = False,
) -> TransportUserTrainClassDetails:
    first_row = get_first_row(size, page)
    class_data = get_transport_user_class_details(
        get_db_connection(),
        user_id,
        class_number,
        datetime(year, 1, 1),
        datetime(year + 1, 1, 1),
        size,
        first_row,
        descending,
    )
    if class_data is None:
        raise HTTPException(
            status_code=404,
            detail=f"Train class {class_number} not found for user {user_id}",
        )
    return TransportUserTrainClassDetails(
        class_data.class_no,
        class_data.class_name,
        class_data.class_count,
        class_data.distance,
        class_data.duration,
        create_page(
            class_data.class_legs or [],
            class_data.class_count,
            size,
            page,
            request,
        ),
    )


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
    summary="Get stock unit data and paginated legs for a user and unit",
)
async def get_train_unit(
    request: Request,
    user_id: int,
    unit_number: int,
    from_: Optional[datetime] = None,
    to: Optional[datetime] = None,
    page: int = 1,
    size: int = 10,
    descending: bool = False,
) -> TransportUserTrainUnitDetails:
    first_row = get_first_row(size, page)
    unit_data = get_transport_user_unit_details(
        get_db_connection(),
        user_id,
        unit_number,
        from_,
        to,
        size,
        first_row,
        descending,
    )
    if unit_data is None:
        raise HTTPException(
            status_code=404,
            detail=f"Train unit {unit_number} not found for user {user_id}",
        )
    return TransportUserTrainUnitDetails(
        unit_data.unit_number,
        unit_data.unit_class,
        unit_data.unit_subclass,
        unit_data.unit_cars,
        unit_data.unit_count,
        unit_data.distance,
        unit_data.duration,
        create_page(
            unit_data.unit_legs or [],
            unit_data.unit_count,
            size,
            page,
            request,
        ),
    )


@router.get(
    "/units/{unit_number}/years/{year}",
    summary="Get stock unit data and paginated legs for a user and unit in a year",
)
async def get_train_unit_by_year(
    request: Request,
    user_id: int,
    unit_number: int,
    year: int,
    page: int = 1,
    size: int = 10,
    descending: bool = False,
) -> TransportUserTrainUnitDetails:
    first_row = get_first_row(size, page)
    unit_data = get_transport_user_unit_details(
        get_db_connection(),
        user_id,
        unit_number,
        datetime(year, 1, 1),
        datetime(year + 1, 1, 1),
        size,
        first_row,
        descending,
    )
    if unit_data is None:
        raise HTTPException(
            status_code=404,
            detail=f"Train unit {unit_number} not found for user {user_id}",
        )
    return TransportUserTrainUnitDetails(
        unit_data.unit_number,
        unit_data.unit_class,
        unit_data.unit_subclass,
        unit_data.unit_cars,
        unit_data.unit_count,
        unit_data.distance,
        unit_data.duration,
        create_page(
            unit_data.unit_legs or [],
            unit_data.unit_count,
            size,
            page,
            request,
        ),
    )

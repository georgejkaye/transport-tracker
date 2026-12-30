from dataclasses import dataclass
from datetime import date, datetime
from typing import Optional

from api.api.extract.train.operators import get_operator_summary_page
from api.api.pagination import Page
from api.db.types.train.operator import (
    TrainBrandReference,
)
from fastapi import APIRouter, HTTPException, Request

from api.api.lifespan import (
    OperatorBrandLookup,
    get_db_connection,
    get_operator_brand_lookup,
)
from api.api.responses import ErrorResponse
from api.db.functions.select.train.operator import (
    select_train_operator_details_by_id_fetchone,
)
from api.db.functions.select.train.stock import (
    select_train_operator_vehicles_fetchall,
)

router = APIRouter(prefix="/operators", tags=["train/operators"])


@dataclass
class TrainOperatorSummary:
    id: int
    code: str
    name: str
    start_date: Optional[date]
    end_date: Optional[date]
    bg_colour: Optional[str]
    fg_colour: Optional[str]


@router.get("", summary="Get operators")
async def get_operators(
    request: Request,
    include_historic: bool = False,
    page: int = 1,
    size: int = 10,
) -> Page[TrainOperatorSummary]:
    result = get_operator_summary_page(
        get_db_connection(), include_historic, page, size, request
    )
    return Page(
        [
            TrainOperatorSummary(
                operator.train_operator_id,
                operator.code,
                operator.name,
                operator.dates.lower,
                operator.dates.upper,
                operator.bg_colour,
                operator.fg_colour,
            )
            for operator in result.items
        ],
        result.meta,
        result.links,
    )


@router.get("/lookup", summary="Get operator lookup")
async def get_operator_colours() -> OperatorBrandLookup:
    return get_operator_brand_lookup()


@dataclass
class TrainOperatorVehicleSummary:
    train_vehicle_id: int
    vehicle_no: int
    vehicle_name: Optional[str]
    train_class_id: int
    class_no: int
    class_name: Optional[str]
    train_subclass_id: Optional[int]
    subclass_no: Optional[int]
    subclass_name: Optional[str]
    cars: int
    brand: Optional[TrainBrandReference]
    start_date: Optional[date]
    end_date: Optional[date]


@dataclass
class TrainOperatorVehiclesResponse:
    id: int
    code: str
    name: str
    start_date: Optional[date]
    end_date: Optional[date]
    vehicles: list[TrainOperatorVehicleSummary]


@router.get(
    "/{operator_id}/vehicles",
    summary="Get vehicles for operator",
    responses={404: {"model": ErrorResponse}},
)
async def get_vehicles_for_operator(
    operator_id: int,
    brand_id: Optional[int] = None,
    run_date: Optional[datetime] = None,
) -> TrainOperatorVehiclesResponse:
    conn = get_db_connection()
    operator = select_train_operator_details_by_id_fetchone(conn, operator_id)
    if operator is None:
        raise HTTPException(404)
    vehicles = select_train_operator_vehicles_fetchall(
        get_db_connection(), operator_id, brand_id, run_date
    )
    return TrainOperatorVehiclesResponse(
        operator.operator_id,
        operator.operator_code,
        operator.operator_name,
        operator.operation_range.lower,
        operator.operation_range.upper,
        [
            TrainOperatorVehicleSummary(
                vehicle.train_vehicle_id,
                vehicle.vehicle_no,
                vehicle.vehicle_name,
                vehicle.train_class_id,
                vehicle.class_no,
                vehicle.class_name,
                vehicle.train_subclass_id,
                vehicle.subclass_no,
                vehicle.subclass_name,
                vehicle.cars,
                vehicle.brand,
                vehicle.dates.lower,
                vehicle.dates.upper,
            )
            for vehicle in vehicles
        ],
    )

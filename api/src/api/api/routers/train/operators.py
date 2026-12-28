from dataclasses import dataclass
from datetime import date, datetime
from typing import Optional

from api.db.functions.select.train.stock import (
    select_train_operator_vehicles_fetchall,
)
from api.db.types.train.operator import (
    TrainBrandSummary,
)
from fastapi import APIRouter

from api.api.lifespan import (
    OperatorBrandLookup,
    get_db_connection,
    get_operator_brand_lookup,
)

router = APIRouter(prefix="/operators", tags=["train/operators"])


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
    brand: Optional[TrainBrandSummary]
    start_date: Optional[date]
    end_date: Optional[date]


@router.get("/{operator_id}/vehicles", summary="Get vehicles for operator")
async def get_vehicles_for_operator(
    operator_id: int,
    brand_id: Optional[int] = None,
    run_date: Optional[datetime] = None,
) -> list[TrainOperatorVehicleSummary]:
    vehicles = select_train_operator_vehicles_fetchall(
        get_db_connection(), operator_id, brand_id, run_date
    )
    return [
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
    ]

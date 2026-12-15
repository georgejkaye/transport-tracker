from dataclasses import dataclass
from datetime import date, datetime, timedelta
from typing import Optional

from fastapi import HTTPException, Request
from psycopg import Connection

from api.api.pagination import (
    Page,
    create_page,
    get_first_row,
    get_paginated_results,
)
from api.db.functions.select.bus.user.vehicle import (
    select_bus_vehicle_user_details_by_user_id_and_vehicle_id_page_fetchone,
    select_bus_vehicle_user_details_by_user_id_page_fetchall,
    select_bus_vehicle_user_details_count_by_user_id_and_vehicle_id_fetchone,
    select_bus_vehicle_user_details_count_by_user_id_fetchone,
)
from api.db.types.bus.user.vehicle import (
    BusVehicleLegDetails,
)
from api.db.types.bus.vehicle import (
    BusVehicleOperatorSummary as DatabaseBusVehicleOperatorSummary,
)
from api.db.types.count import CountResult


@dataclass
class TransportUserBusVehicleOperatorSummary:
    bus_operator_id: int
    name: str
    national_operator_code: str
    start_date: Optional[date]
    end_date: Optional[date]


@dataclass
class TransportUserBusVehicleSummary:
    vehicle_id: int
    identifier: Optional[str]
    name: Optional[str]
    numberplate: Optional[str]
    operators: list[TransportUserBusVehicleOperatorSummary]
    count: int
    duration: timedelta


@dataclass
class TransportUserBusVehicleDetails:
    vehicle_id: int
    identifier: Optional[str]
    name: Optional[str]
    numberplate: Optional[str]
    operators: list[TransportUserBusVehicleOperatorSummary]
    legs: Page[BusVehicleLegDetails]
    duration: Optional[timedelta]


def _vehicle_operator_summary(
    operator: DatabaseBusVehicleOperatorSummary,
) -> TransportUserBusVehicleOperatorSummary:
    return TransportUserBusVehicleOperatorSummary(
        operator.bus_operator_id,
        operator.name,
        operator.national_operator_code,
        operator.dates.lower,
        operator.dates.upper,
    )


def _vehicle_operator_summaries(
    operators: list[DatabaseBusVehicleOperatorSummary],
) -> list[TransportUserBusVehicleOperatorSummary]:
    return [_vehicle_operator_summary(operator) for operator in operators]


def get_bus_vehicle_summary_page(
    conn: Connection,
    user_id: int,
    start_datetime: Optional[datetime],
    end_datetime: Optional[datetime],
    page: int,
    size: int,
    request: Request,
) -> Page[TransportUserBusVehicleSummary]:
    page_result = get_paginated_results(
        lambda: select_bus_vehicle_user_details_count_by_user_id_fetchone(
            conn, user_id, start_datetime, end_datetime
        ),
        lambda rows_to_return, first_row: select_bus_vehicle_user_details_by_user_id_page_fetchall(
            conn,
            user_id,
            start_datetime,
            end_datetime,
            first_row,
            rows_to_return,
        ),
        size,
        page,
        request,
    )
    return Page(
        [
            TransportUserBusVehicleSummary(
                vehicle.vehicle_id,
                vehicle.identifier,
                vehicle.name,
                vehicle.numberplate,
                _vehicle_operator_summaries(vehicle.operators),
                vehicle.count,
                vehicle.duration,
            )
            for vehicle in page_result.items
        ],
        page_result.meta,
        page_result.links,
    )


def get_bus_vehicle_details_page(
    conn: Connection,
    user_id: int,
    vehicle_id: int,
    start_datetime: Optional[datetime],
    end_datetime: Optional[datetime],
    page: int,
    size: int,
    request: Request,
) -> Optional[TransportUserBusVehicleDetails]:
    first_row = get_first_row(size, page)
    vehicle = (
        select_bus_vehicle_user_details_by_user_id_and_vehicle_id_page_fetchone(
            conn,
            user_id,
            vehicle_id,
            start_datetime,
            end_datetime,
            first_row,
            size,
        )
    )
    if vehicle is None:
        return None

    count: Optional[CountResult] = (
        select_bus_vehicle_user_details_count_by_user_id_and_vehicle_id_fetchone(
            conn, user_id, vehicle_id, start_datetime, end_datetime
        )
    )
    if count is None:
        raise HTTPException(500, "Could not get count")

    return TransportUserBusVehicleDetails(
        vehicle.vehicle_id,
        vehicle.identifier,
        vehicle.name,
        vehicle.numberplate,
        _vehicle_operator_summaries(vehicle.operators),
        create_page(vehicle.legs, count.count, size, page, request),
        vehicle.duration,
    )

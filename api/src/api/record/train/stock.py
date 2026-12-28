from typing import Optional

from api.db.types.train.operator import TrainOperatorVehicleSummary
from api.db.types.train.stock import (
    TrainClassWithSubclassesSummary,
    TrainOptionalSubclassSummary,
)
from api.record.classes import StockReport, StockSegment
from api.utils.interactive.classes import PickMultiple, PickSingle, PickUnknown
from api.utils.interactive.input import (
    get_choice_from_input,
    get_choices_from_input,
    get_int_from_input,
    get_int_from_list_from_input,
    print_information,
)


def get_next_segment_stock(
    vehicles: list[TrainOperatorVehicleSummary],
    stock_list: list[TrainClassWithSubclassesSummary],
    previous_stock_segment: Optional[StockSegment],
) -> list[StockReport]:
    previous_stock = _get_stock_from_previous_stock_segment(
        previous_stock_segment
    )
    remaining_stock = _get_remaining_stock_from_previous_stock_segment(
        previous_stock
    )
    new_stock = _get_new_stock(vehicles, stock_list)
    return remaining_stock + new_stock


def _get_stock_from_previous_stock_segment(
    previous_stock_segment: Optional[StockSegment],
) -> list[StockReport]:
    return (
        previous_stock_segment.stock_reports
        if previous_stock_segment is not None
        else []
    )


def _get_remaining_stock_from_previous_stock_segment(
    previous_stock: list[StockReport],
) -> list[StockReport]:
    if len(previous_stock) == 0:
        return []
    result = get_choices_from_input(
        "Which units remain",
        previous_stock,
        _string_of_stock_report,
    )
    match result:
        case None:
            return []
        case PickMultiple(choices):
            return choices


def _string_of_stock_report(report: StockReport) -> str:
    if report.class_no is None:
        return "Unknown"
    if report.subclass_no is not None:
        return str(report.stock_no)
    if report.subclass_no is None:
        return f"Class {report.class_no}"
    return f"Class {report.class_no}/{report.subclass_no}"


def _get_new_stock(
    vehicles: list[TrainOperatorVehicleSummary],
    stock_list: list[TrainClassWithSubclassesSummary],
) -> list[StockReport]:
    number_of_units = get_int_from_input("Number of new units")
    if number_of_units is None:
        return []
    new_stock: list[StockReport] = []
    for i in range(0, number_of_units):
        print_information(f"Selecting unit {i + 1}")
        stock_report = _get_unit_report_from_input(vehicles, stock_list)
        if stock_report is None:
            return []
        new_stock.append(stock_report)
    return new_stock


def _get_vehicle_from_input(
    vehicles: list[TrainOperatorVehicleSummary],
) -> Optional[TrainOperatorVehicleSummary]:
    return get_int_from_list_from_input(
        "Vehicle no", vehicles, lambda v: v.vehicle_no, unknown=True
    )


def _get_unit_class_from_input(
    operator_stock: list[TrainClassWithSubclassesSummary],
) -> Optional[TrainClassWithSubclassesSummary]:
    chosen_class = get_choice_from_input(
        "Class number",
        _sort_by_classes(operator_stock),
        unknown=True,
        display=_string_of_class,
    )
    match chosen_class:
        case PickSingle(stock_class_choice):
            return stock_class_choice
        case _:
            return None


def _get_unit_subclass_from_input(
    stock: TrainClassWithSubclassesSummary,
) -> Optional[PickUnknown | PickSingle[TrainOptionalSubclassSummary]]:
    if len(stock.subclasses) == 1:
        return PickSingle(stock.subclasses[0])
    else:
        chosen_subclass = get_choice_from_input(
            "Subclass no",
            _sort_by_subclasses(stock.subclasses),
            unknown=True,
            cancel=False,
            display=lambda c: _string_of_class_and_subclass(stock, c),
        )
        match chosen_subclass:
            case None:
                return None
            case PickUnknown():
                return chosen_subclass
            case PickSingle(_):
                return chosen_subclass
            case _:
                return None


def _get_unit_cars_from_input(
    stock_class: TrainClassWithSubclassesSummary,
    stock_subclass: TrainOptionalSubclassSummary,
) -> PickUnknown | PickSingle[int] | None:
    if len(stock_subclass.stock_cars) == 1:
        print_information(
            f"{_string_of_class_and_subclass(stock_class, stock_subclass, name=False)} always has {stock_subclass.stock_cars[0]} cars"
        )
        return PickSingle(stock_subclass.stock_cars[0])
    result = get_choice_from_input(
        "Number of cars",
        stock_subclass.stock_cars,
        lambda c: f"{c} car{'s' if c > 1 else ''}",
        unknown=True,
    )
    match result:
        case None:
            return None
        case PickUnknown():
            return result
        case PickSingle(_):
            return result
        case _:
            return None


def _sort_by_classes(
    stock: list[TrainClassWithSubclassesSummary],
) -> list[TrainClassWithSubclassesSummary]:
    return sorted(stock, key=lambda x: x.class_no)


def _sort_by_subclasses(
    stock: list[TrainOptionalSubclassSummary],
) -> list[TrainOptionalSubclassSummary]:
    return sorted(
        stock,
        key=lambda c: (c.subclass_no if c.subclass_no is not None else -1),
    )


def _string_of_class(stock_class: TrainClassWithSubclassesSummary) -> str:
    string = f"Class {stock_class.class_no}"
    if stock_class.name is not None:
        string = f"{string} ({stock_class.name})"
    return string


def _string_of_class_and_subclass(
    stock: TrainClassWithSubclassesSummary,
    subclass: TrainOptionalSubclassSummary,
    name: bool = True,
) -> str:
    string = f"Class {stock.class_no}"
    if subclass.subclass_no is not None:
        string = f"{string}/{subclass.subclass_no}"
    if name:
        if subclass.name is not None:
            string = f"{string} ({subclass.name})"
        elif stock.name is not None:
            string = f"{string} ({stock.name})"
    return string


def _get_unit_report_from_input(
    vehicles: list[TrainOperatorVehicleSummary],
    stock_list: list[TrainClassWithSubclassesSummary],
) -> Optional[StockReport]:
    vehicle = _get_vehicle_from_input(vehicles)
    if vehicle is not None:
        return StockReport(
            vehicle.class_no,
            vehicle.subclass_no,
            vehicle.vehicle_no,
            vehicle.cars,
        )
    print_information("Creating partial stock report")
    stock_class = _get_unit_class_from_input(stock_list)
    if stock_class is None:
        return None
    stock_subclass = _get_stock_subclass_data(stock_class)
    stock_cars = _get_stock_cars(stock_class, stock_subclass)
    return StockReport(
        stock_class.class_no,
        (stock_subclass.subclass_no if stock_subclass is not None else None),
        None,
        stock_cars,
    )


def _get_stock_subclass_data(
    stock_data: Optional[TrainClassWithSubclassesSummary],
) -> Optional[TrainOptionalSubclassSummary]:
    if stock_data is not None:
        stock_subclass_input = _get_unit_subclass_from_input(stock_data)
        match stock_subclass_input:
            case PickSingle(stock_subclass_choice):
                return stock_subclass_choice
            case _:
                return None
    else:
        return None


def _get_stock_cars(
    stock_data: Optional[TrainClassWithSubclassesSummary],
    stock_subclass_data: Optional[TrainOptionalSubclassSummary],
) -> Optional[int]:
    if stock_data is not None and stock_subclass_data is not None:
        stock_cars_input = _get_unit_cars_from_input(
            stock_data, stock_subclass_data
        )
        match stock_cars_input:
            case PickSingle(form):
                return form
            case _:
                return None
    return None

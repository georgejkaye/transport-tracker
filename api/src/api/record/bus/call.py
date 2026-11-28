from dataclasses import dataclass

from api.db.types.bus.journey import BusCallInData


@dataclass
class AlightAtCall:
    call: BusCallInData


@dataclass
class RemainOnBoard:
    pass


type AlightOption = AlightAtCall | RemainOnBoard


def _string_of_bus_call_in(bus_call: BusCallInData) -> str:
    if bus_call.plan_arr is not None:
        time_string = f" arr {bus_call.plan_arr.strftime('%H:%M')}"
    else:
        time_string = ""
    if bus_call.plan_dep is not None:
        time_string = f"{time_string} dep {bus_call.plan_dep.strftime('%H:%M')}"
    return f"{bus_call.stop_name}{time_string}"


def string_of_alight_option(alight_option: AlightOption) -> str:
    match alight_option:
        case AlightAtCall(call):
            return _string_of_bus_call_in(call)
        case _:
            return "Remain on board"

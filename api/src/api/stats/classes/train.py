from dataclasses import dataclass
from datetime import timedelta
from decimal import Decimal

from api.db.types.train.leg import TrainLegSummary
from api.db.types.train.user.operator import TransportUserTrainOperatorSummary
from api.db.types.train.user.vehicle import (
    TransportUserTrainClassSummary,
    TransportUserTrainUnitSummary,
)
from api.db.types.user import (
    TransportUserDetailsTrainLegOutData,
    TransportUserDetailsTrainStationOutData,
    TransportUserTrainOperatorStats,
)


@dataclass
class UserTrainStats:
    leg_stats: TransportUserDetailsTrainLegOutData
    station_stats: TransportUserDetailsTrainStationOutData
    operator_stats: TransportUserTrainOperatorStats


@dataclass
class UserTrainYearStats:
    year: int
    leg_stats: TransportUserDetailsTrainLegOutData
    station_stats: TransportUserDetailsTrainStationOutData
    operator_stats: TransportUserTrainOperatorStats


@dataclass
class UserTrainAllStats:
    overall_stats: UserTrainStats
    year_stats: list[UserTrainYearStats]


@dataclass
class TrainStats:
    leg_count: int
    total_distance: Decimal
    longest_distance: Decimal
    longest_distance_legs: list[TrainLegSummary]
    shortest_distance: Decimal
    shortest_distance_legs: list[TrainLegSummary]
    total_duration: timedelta
    longest_duration: timedelta
    longest_duration_legs: list[TrainLegSummary]
    shortest_duration: timedelta
    shortest_duration_legs: list[TrainLegSummary]
    total_delay: int
    longest_delay: int
    longest_delay_legs: list[TrainLegSummary]
    shortest_delay: int
    shortest_delay_legs: list[TrainLegSummary]
    operator_count: int
    top_operators: list[TransportUserTrainOperatorSummary]
    class_count: int
    top_classes: list[TransportUserTrainClassSummary]
    unit_count: int
    top_units: list[TransportUserTrainUnitSummary]
    operator_stats: TransportUserTrainOperatorStats

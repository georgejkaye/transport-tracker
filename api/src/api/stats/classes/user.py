from dataclasses import dataclass

from api.stats.classes.train import UserTrainAllStats


@dataclass
class UserDetails:
    user_id: int
    display_name: str
    train_stats: UserTrainAllStats

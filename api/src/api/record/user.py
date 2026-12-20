from psycopg import Connection

from api.db.functions.select.user.details import (
    select_user_public_data_fetchall,
)
from api.db.types.user import TransportUserSummary
from api.utils.interactive.classes import PickMultiple
from api.utils.interactive.input import get_choices_from_input


def string_of_user_for_input_select(user: TransportUserSummary) -> str:
    return f"{user.display_name} ({user.user_id})"


def get_users_from_input(conn: Connection) -> list[TransportUserSummary]:
    users = select_user_public_data_fetchall(conn)
    input_choice = get_choices_from_input(
        "User", users, string_of_user_for_input_select
    )
    match input_choice:
        case PickMultiple(users):
            return users
        case _:
            return []

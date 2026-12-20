from collections.abc import Generator
from dataclasses import dataclass
from datetime import datetime
from typing import Any

from fastapi import Depends
from fastapi_users.db import BaseUserDatabase
from fastapi_users.models import UserProtocol
from psycopg import Connection

from api.api.lifespan import get_db_connection
from api.db.functions.users.delete import delete_user
from api.db.functions.users.insert import insert_user_fetchone
from api.db.functions.users.select import (
    select_user_details_by_email_fetchone,
    select_user_details_by_user_id_fetchone,
)
from api.db.functions.users.update import update_user_fetchone
from api.db.types.user import TransportUserDetails


@dataclass
class FastApiUser(UserProtocol[int]):
    id: int
    email: str
    display_name: str
    hashed_password: str
    is_active: bool
    is_superuser: bool
    is_verified: bool
    last_verify_request: datetime | None


def user_to_fast_api_user(user: TransportUserDetails) -> FastApiUser:
    return FastApiUser(
        user.user_id,
        user.email,
        user.display_name,
        user.hashed_password,
        user.is_active,
        user.is_superuser,
        user.is_verified,
        user.last_verify_request,
    )


def optional_user_to_fast_api_user(
    user: TransportUserDetails | None,
) -> FastApiUser | None:
    return user_to_fast_api_user(user) if user is not None else None


class UserDatabase(BaseUserDatabase[FastApiUser, int]):
    def __init__(self, conn: Connection):
        super().__init__()
        self.conn = conn

    async def get(self, id: int) -> FastApiUser | None:
        return optional_user_to_fast_api_user(
            select_user_details_by_user_id_fetchone(self.conn, id)
        )

    async def get_by_email(self, email: str) -> FastApiUser | None:
        return optional_user_to_fast_api_user(
            select_user_details_by_email_fetchone(self.conn, email)
        )

    async def create(self, create_dict: dict[str, Any]) -> FastApiUser:
        user = insert_user_fetchone(
            self.conn,
            create_dict["email"],
            create_dict["display_name"],
            create_dict["hashed_password"],
        )
        if user is None:
            raise RuntimeError("Could not insert user")
        return user_to_fast_api_user(user)

    async def update(
        self, user: FastApiUser, update_dict: dict[str, Any]
    ) -> FastApiUser:
        updated_user = update_user_fetchone(
            self.conn,
            user.id,
            update_dict.get("email"),
            update_dict.get("display_name"),
            update_dict.get("hashed_password"),
            update_dict.get("is_active"),
            update_dict.get("is_superuser"),
            update_dict.get("is_verified"),
            update_dict.get("last_verify_request"),
        )
        if updated_user is None:
            raise RuntimeError("Could not update user")
        return user_to_fast_api_user(updated_user)

    async def delete(self, user: FastApiUser) -> None:
        delete_user(self.conn, user.id)


def get_user_db(
    conn: Connection = Depends(get_db_connection),
) -> Generator[UserDatabase, None, None]:
    yield UserDatabase(conn)

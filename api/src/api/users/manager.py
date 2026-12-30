from collections.abc import AsyncGenerator
from datetime import datetime, timedelta, timezone
from typing import Optional

from api.utils.result import Failure, Success
from fastapi import Depends, HTTPException, Request
from fastapi_users import BaseUserManager, IntegerIDMixin
from fastapi_users.db import BaseUserDatabase
from psycopg import Connection

from api.api.lifespan import get_db_connection, get_email_manager
from api.db.functions.users.update import update_user_last_verify_request
from api.users.db import FastApiUser, get_user_db
from api.utils.emails.manager import EmailManager
from api.utils.environment import (
    get_int_env_variable,
    get_mandatory_env_variable,
    get_mandatory_secret,
)


class UserManager(IntegerIDMixin, BaseUserManager[FastApiUser, int]):
    def __init__(
        self,
        user_db: BaseUserDatabase[FastApiUser, int],
        conn: Connection,
        email_manager: EmailManager,
        client_protocol: str,
        client_host: str,
        client_port: Optional[int],
        user_secret: str,
    ):
        super().__init__(user_db)
        self.conn = conn
        self.email_manager = email_manager
        self.client_protocol = client_protocol
        self.client_host = client_host
        self.client_port = client_port
        self.reset_password_token_secret = user_secret
        self.verification_token_secret = user_secret

    async def on_after_register(
        self, user: FastApiUser, request: Optional[Request] = None
    ) -> None:
        _ = request
        print(f"User {user.id} has registered.")

    async def on_after_forgot_password(
        self, user: FastApiUser, token: str, request: Optional[Request] = None
    ) -> None:
        _ = request
        print(f"User {user.id} has forgot their password. Reset token: {token}")
        self.send_forgot_password_email(user, token)

    async def on_after_request_verify(
        self, user: FastApiUser, token: str, request: Optional[Request] = None
    ) -> None:
        _ = request
        print(
            f"Verification requested for user {user.id}. Verification token: {token}"
        )
        request_time = datetime.now(timezone.utc)
        if user.last_verify_request is not None:
            timedelta_since_last_request = (
                request_time - user.last_verify_request
            )
            should_send_email = timedelta_since_last_request >= timedelta(
                minutes=15
            )
        else:
            should_send_email = True
        if should_send_email:
            self.send_verify_email(user, token)
            update_user_last_verify_request(self.conn, user.id, request_time)
        else:
            print("15 minutes not passed since last verify request")

    def send_verify_email(self, user: FastApiUser, token: str) -> None:
        body = self.email_manager.write_email_template(
            "verify.txt",
            {"verify_url": self._get_client_url(f"/verify/{token}")},
        )
        message = self.email_manager.write_email(
            "Verify your account", user.email, body
        )
        match self.email_manager.send_email(message):
            case Failure(_):
                raise HTTPException(500)
            case Success(_):
                pass

    def send_forgot_password_email(self, user: FastApiUser, token: str) -> None:
        body = self.email_manager.write_email_template(
            "forgot-password.txt",
            {"reset_url": self._get_client_url(f"/reset/{token}")},
        )
        message = self.email_manager.write_email(
            "Password reset request", user.email, body
        )
        match self.email_manager.send_email(message):
            case Failure(_):
                raise HTTPException(500)
            case Success(_):
                pass

    def _get_client_url(self, path: str) -> str:
        base_origin = f"{self.client_protocol}://{self.client_host}"
        if self.client_port is not None:
            origin = f"{base_origin}:{self.client_port}"
        else:
            origin = base_origin
        return f"{origin}{path}"


async def get_user_manager(
    user_db: BaseUserDatabase[FastApiUser, int] = Depends(get_user_db),
    conn: Connection = Depends(get_db_connection),
    email_manager: EmailManager = Depends(get_email_manager),
) -> AsyncGenerator[UserManager, None]:
    yield UserManager(
        user_db,
        conn,
        email_manager,
        get_mandatory_env_variable("PUBLIC_CLIENT_PROTOCOL"),
        get_mandatory_env_variable("PUBLIC_CLIENT_HOST"),
        get_int_env_variable("PUBLIC_CLIENT_PORT"),
        get_mandatory_secret("USER_SECRET_FILE"),
    )

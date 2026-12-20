from fastapi import APIRouter, Depends
from fastapi.routing import APIRoute

from api.api.users import current_user, fastapi_users
from api.db.types.user import TransportUserSummary
from api.users.auth import auth_backend
from api.users.db import FastApiUser
from api.users.schemas import UserCreate, UserRead

router = APIRouter(prefix="/auth")

fastapi_summary_mappings = {
    "/login": "Login",
    "/logout": "Logout",
    "/register": "Register as a new user",
    "/request-verify-token": "Request a user verification token",
    "/verify": "Verify a user verification token",
    "/forgot-password": "Request a password reset",
    "/reset-password": "Reset a password",
}


fastapi_auth_router = fastapi_users.get_auth_router(
    auth_backend, requires_verification=True
)
fastapi_register_router = fastapi_users.get_register_router(
    UserRead, UserCreate
)
fastapi_verify_router = fastapi_users.get_verify_router(UserRead)
fastapi_reset_router = fastapi_users.get_reset_password_router()

for route in (
    fastapi_auth_router.routes
    + fastapi_register_router.routes
    + fastapi_verify_router.routes
    + fastapi_reset_router.routes
):
    if (
        isinstance(route, APIRoute)
        and (new_name := fastapi_summary_mappings.get(route.path)) is not None
    ):
        route.summary = new_name


@router.get("/me", summary="Get details for the current user", tags=["auth"])
async def get_me(
    user: FastApiUser = Depends(current_user),
) -> TransportUserSummary:
    return TransportUserSummary(user.id, user.display_name)


router.include_router(
    fastapi_auth_router,
    prefix="/jwt",
    tags=["auth"],
)

router.include_router(
    fastapi_register_router,
    tags=["auth"],
)

router.include_router(
    fastapi_verify_router,
    tags=["auth"],
)

router.include_router(
    fastapi_reset_router,
    tags=["auth"],
)

from fastapi import FastAPI, HTTPException, Request
from fastapi.responses import JSONResponse
from fastapi_users.router.common import ErrorCode

from api.api.lifespan import lifespan
from api.api.routers import auth
from api.api.routers.train import train
from api.api.routers.users import user
from api.api.routers.utils import utils
from api.utils.environment import get_mandatory_env_variable

app = FastAPI(
    title="Train tracker API",
    summary="API for interacting with the train tracker",
    version=get_mandatory_env_variable("VERSION"),
    contact={
        "name": "George Kaye",
        "email": "georgejkaye@gmail.com",
        "url": "https://georgejkaye.com",
    },
    license_info={
        "name": "GNU General Public License v3.0",
        "url": "https://www.gnu.org/licenses/gpl-3.0.en.html",
    },
    lifespan=lifespan,
)


@app.exception_handler(HTTPException)
async def http_exception_handler(
    request: Request, exception: HTTPException
) -> JSONResponse:
    if (
        exception.status_code == 400
        and exception.detail == ErrorCode.LOGIN_USER_NOT_VERIFIED
    ):
        return JSONResponse(
            status_code=400, content={"detail": ErrorCode.LOGIN_BAD_CREDENTIALS}
        )
    return JSONResponse(
        status_code=exception.status_code,
        content={"detail": exception.detail},
        headers=getattr(exception, "headers", None),
    )


@app.get("/hc", summary="Healthcheck", tags=["debug"])
async def get_healthcheck() -> str:
    return "Hello!"


app.include_router(auth.router)
app.include_router(train.router)
app.include_router(user.router)
app.include_router(utils.router)

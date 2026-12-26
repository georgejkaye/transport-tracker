from fastapi_users import FastAPIUsers

from api.users.auth import auth_backend
from api.users.db import FastApiUser
from api.users.manager import get_user_manager

fastapi_users = FastAPIUsers[FastApiUser, int](get_user_manager, [auth_backend])
current_user = fastapi_users.current_user()

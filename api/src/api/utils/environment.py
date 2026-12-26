import os
from typing import Optional

from dotenv import load_dotenv

load_dotenv()


def get_env_variable(key: str) -> Optional[str]:
    val = os.environ.get(key)
    return val


def get_int_env_variable(key: str) -> Optional[int]:
    val = get_env_variable(key)
    if val is None or val == "":
        return None
    try:
        return int(val)
    except ValueError:
        raise RuntimeError("Environment variable {key} is not int")


def get_mandatory_int_env_variable(
    key: str, default: Optional[int] = None
) -> int:
    val = get_int_env_variable(key)
    if val is None:
        if default is not None:
            return default
        raise KeyError(f"Environment variable {key} not set")
    return val


def get_mandatory_env_variable(key: str, default: Optional[str] = None) -> str:
    value = get_env_variable(key)
    if value is None:
        if default is not None:
            return default
        raise KeyError(f"Environment variable {key} not set")
    return value


def get_secret_file_contents(file: str) -> str:
    with open(file, "r") as f:
        return f.readline().rstrip()


def get_secret(key: str) -> Optional[str]:
    file = get_env_variable(key)
    if file is not None and os.path.exists(file):
        return get_secret_file_contents(file)
    return None


def get_mandatory_secret(key: str) -> str:
    try:
        file = get_mandatory_env_variable(key)
    except KeyError as e:
        raise KeyError(f"Could not get secret {key}: {e.args[0]}")
    try:
        return get_secret_file_contents(file)
    except FileNotFoundError as e:
        raise FileNotFoundError(f"Could not get secret {key}: {e.args[1]}")

from pathlib import Path

import uvicorn

from api.utils.environment import get_env_variable, get_mandatory_env_variable


def start() -> None:
    api_env = get_mandatory_env_variable("API_ENV")
    if api_env in ["prod", "ci"]:
        reload = False
        reload_dirs = None
    elif api_env == "dev":
        reload = True
        source_root = Path(__file__).resolve().parents[1]
        reload_dirs = [
            str(path)
            for path in sorted(source_root.iterdir())
            if path.is_dir() and path.name not in {"__pycache__"}
        ]
    else:
        raise RuntimeError(f"Invalid API_ENV set: {api_env}")
    port_var = get_env_variable("API_PORT")
    if port_var is None or port_var == "":
        port = 8000
    elif not port_var.isnumeric():
        raise RuntimeError(f"API_PORT must be number but it is {port_var}")
    else:
        port = int(port_var)
    uvicorn.run(
        "api.api.app:app",
        host="0.0.0.0",
        port=port,
        reload=reload,
        reload_dirs=reload_dirs,
        reload_delay=1.0,
    )


if __name__ == "__main__":
    start()

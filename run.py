from app.config import AppConfig
from app.server import serve


if __name__ == "__main__":
    serve(AppConfig.from_env())

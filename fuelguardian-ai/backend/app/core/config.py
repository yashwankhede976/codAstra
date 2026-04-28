from functools import lru_cache

from pydantic_settings import BaseSettings, SettingsConfigDict


class Settings(BaseSettings):
    app_name: str = "FuelGuardian AI API"
    env: str = "dev"
    host: str = "0.0.0.0"
    port: int = 8000
    gemini_api_key: str = ""
    google_maps_api_key: str = ""
    firebase_project_id: str = ""
    firebase_credentials_path: str = ""

    model_config = SettingsConfigDict(
        env_file=".env",
        env_file_encoding="utf-8",
        case_sensitive=False,
        extra="ignore",
    )


@lru_cache
def get_settings() -> Settings:
    return Settings()

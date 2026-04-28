from fastapi import FastAPI

from app.api.v1.routes_control_tower import router as control_tower_router
from app.api.v1.routes_health import router as health_router
from app.api.v1.routes_simulation import router as simulation_router
from app.core.config import get_settings

settings = get_settings()
app = FastAPI(title=settings.app_name, version="0.1.0")

app.include_router(health_router)
app.include_router(control_tower_router)
app.include_router(simulation_router)


@app.get("/")
def root() -> dict:
    return {
        "name": settings.app_name,
        "env": settings.env,
        "message": "FuelGuardian AI control tower backend is running",
    }

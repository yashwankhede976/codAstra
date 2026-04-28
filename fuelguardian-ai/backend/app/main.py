from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware

from app.api.v1.routes_control_tower import router as control_tower_router
from app.api.v1.routes_health import router as health_router
from app.api.v1.routes_simulation import router as simulation_router
from app.core.config import get_settings

settings = get_settings()
app = FastAPI(title=settings.app_name, version="0.1.0")

app.add_middleware(
    CORSMiddleware,
    allow_origins=[
        "http://localhost:8080",
        "http://127.0.0.1:8080",
        "http://localhost:3000",
        "http://127.0.0.1:3000",
    ],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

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

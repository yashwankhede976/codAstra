from datetime import datetime
from enum import Enum

from pydantic import BaseModel, Field


class PriorityLevel(str, Enum):
    normal = "normal"
    high = "high"
    critical = "critical"


class StationType(str, Enum):
    retail = "retail"
    hospital = "hospital"
    airport = "airport"
    emergency = "emergency"
    industrial = "industrial"


class TankerStatus(str, Enum):
    idle = "idle"
    en_route = "en_route"
    maintenance = "maintenance"
    broken_down = "broken_down"


class Depot(BaseModel):
    depot_id: str
    name: str
    lat: float
    lng: float
    capacity_litres: float
    available_litres: float


class Station(BaseModel):
    station_id: str
    name: str
    lat: float
    lng: float
    station_type: StationType
    inventory_litres: float
    avg_hourly_consumption_litres: float
    priority: PriorityLevel = PriorityLevel.normal


class Tanker(BaseModel):
    tanker_id: str
    capacity_litres: float
    current_load_litres: float
    lat: float
    lng: float
    status: TankerStatus
    assigned_station_id: str | None = None


class DisruptionSignal(BaseModel):
    signal_id: str
    source: str
    category: str
    severity: float = Field(ge=0.0, le=1.0)
    location_hint: str
    created_at: datetime
    metadata: dict = Field(default_factory=dict)


class Recommendation(BaseModel):
    recommendation_id: str
    action: str
    rationale: str
    priority: PriorityLevel
    confidence: float = Field(ge=0.0, le=1.0)
    created_at: datetime


class AgentAction(BaseModel):
    step: str
    detail: str
    timestamp: datetime
    confidence: float = Field(ge=0.0, le=1.0)


class SimulationOutcome(BaseModel):
    scenario_id: str
    stockouts_prevented: int
    delay_minutes_reduced: float
    route_efficiency_gain_pct: float
    critical_deliveries_secured: int
    recovery_time_minutes: float
    network_health_score: float
    recommended_actions: list[Recommendation]

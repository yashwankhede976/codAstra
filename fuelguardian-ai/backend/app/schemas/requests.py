from pydantic import BaseModel, Field


class CrisisScenarioRequest(BaseModel):
    scenario_name: str = Field(default="Monsoon Crisis in Mumbai")
    city: str = Field(default="Mumbai")
    demand_spike_pct: float = Field(default=35.0, ge=0.0, le=200.0)
    include_breakdown: bool = True
    include_road_block: bool = True
    include_weather_event: bool = True


class RecoveryRunRequest(BaseModel):
    use_live_sources: bool = False
    simulate_minutes_ahead: int = Field(default=180, ge=30, le=1440)
    autonomous_execution: bool = True

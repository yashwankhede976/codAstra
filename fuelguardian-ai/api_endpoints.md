# API Endpoints - FuelGuardian AI

Base URL: /api/v1 (optional prefix if reverse proxied)

## Health
- GET /health

## Control Tower
- GET /control-tower/demo
  - Runs complete Monsoon Crisis in Mumbai autonomous workflow.

- POST /control-tower/simulate-crisis
  - Body:
    - scenario_name: string
    - city: string
    - demand_spike_pct: float
    - include_breakdown: bool
    - include_road_block: bool
    - include_weather_event: bool

- POST /control-tower/autonomous-recovery
  - Body:
    - use_live_sources: bool
    - simulate_minutes_ahead: int
    - autonomous_execution: bool

## Simulation
- GET /simulation/what-if?minutes_ahead=240

## Example Response Highlights
- disruption.disruption_probability
- inventory.stockout_risk
- dispatch.dispatch_plan
- simulation.network_health_score
- master_recommendation
- decision_summary

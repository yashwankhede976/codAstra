from fastapi import APIRouter

from app.simulation.digital_twin import run_network_simulation
from app.services.demo_data import mumbai_demo_payload

router = APIRouter(prefix="/simulation", tags=["simulation"])


@router.get("/what-if")
def run_what_if(minutes_ahead: int = 240) -> dict:
    payload = mumbai_demo_payload()
    result = run_network_simulation(
        stations=payload["stations"],
        tankers=payload["tankers"],
        dispatch_plan=[],
        simulate_minutes_ahead=minutes_ahead,
    )
    return {"scenario": payload["scenario_name"], "result": result}

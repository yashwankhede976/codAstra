from fastapi import APIRouter

from app.agents.master_orchestrator_agent import MasterOrchestratorAgent
from app.schemas.requests import CrisisScenarioRequest, RecoveryRunRequest
from app.services.demo_data import mumbai_demo_payload

router = APIRouter(prefix="/control-tower", tags=["control-tower"])
orchestrator = MasterOrchestratorAgent()


@router.get("/demo")
def run_demo() -> dict:
    payload = mumbai_demo_payload()
    return orchestrator.run(city=payload["city"], payload=payload)


@router.post("/simulate-crisis")
def simulate_crisis(request: CrisisScenarioRequest) -> dict:
    payload = mumbai_demo_payload()
    payload.update(request.model_dump())
    return orchestrator.run(city=request.city, payload=payload)


@router.post("/autonomous-recovery")
def autonomous_recovery(request: RecoveryRunRequest) -> dict:
    payload = mumbai_demo_payload()
    payload.update(request.model_dump())
    return orchestrator.run(city=payload["city"], payload=payload)

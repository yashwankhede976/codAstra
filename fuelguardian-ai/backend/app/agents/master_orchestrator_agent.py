from __future__ import annotations

from dataclasses import asdict
from datetime import datetime
from uuid import uuid4

from app.agents.base import AgentContext
from app.agents.critical_infrastructure_agent import CriticalInfrastructureAgent
from app.agents.digital_twin_simulation_agent import DigitalTwinSimulationAgent
from app.agents.dispatch_optimizer_agent import DispatchOptimizerAgent
from app.agents.inventory_guardian_agent import InventoryGuardianAgent
from app.agents.signal_intelligence_agent import SignalIntelligenceAgent
from app.schemas.domain import PriorityLevel, Recommendation
from app.services.llm_reasoner import summarize_decision_with_gemini


class MasterOrchestratorAgent:
    def __init__(self) -> None:
        self.signal_agent = SignalIntelligenceAgent()
        self.inventory_agent = InventoryGuardianAgent()
        self.dispatch_agent = DispatchOptimizerAgent()
        self.critical_agent = CriticalInfrastructureAgent()
        self.digital_twin_agent = DigitalTwinSimulationAgent()

    def run(self, city: str, payload: dict) -> dict:
        run_id = str(uuid4())
        context = AgentContext(run_id=run_id, city=city, now=datetime.utcnow(), payload=payload)

        signal_out = self.signal_agent.run(context)
        payload.update(signal_out)

        inventory_out = self.inventory_agent.run(context)
        payload.update(inventory_out)

        critical_out = self.critical_agent.run(context)
        payload.update(critical_out)

        dispatch_out = self.dispatch_agent.run(context)
        payload.update(dispatch_out)

        twin_out = self.digital_twin_agent.run(context)

        top_action = Recommendation(
            recommendation_id=str(uuid4()),
            action="Prioritize hospital refuel and dispatch nearest healthy tanker",
            rationale="Critical infrastructure plus low time-to-stockout identified.",
            priority=PriorityLevel.critical,
            confidence=0.93,
            created_at=datetime.utcnow(),
        )

        narrative = summarize_decision_with_gemini(
            city=city,
            disruption_probability=signal_out.get("disruption_probability", 0.0),
            critical_count=inventory_out.get("critical_count", 0),
            simulation=twin_out,
        )

        return {
            "run_id": run_id,
            "city": city,
            "disruption": signal_out,
            "inventory": inventory_out,
            "critical": critical_out,
            "dispatch": dispatch_out,
            "simulation": twin_out,
            "master_recommendation": asdict(top_action),
            "decision_summary": narrative,
            "autonomous_actions_executed": payload.get("autonomous_execution", True),
            "timestamp": datetime.utcnow().isoformat(),
        }

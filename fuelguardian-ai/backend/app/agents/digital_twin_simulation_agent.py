from __future__ import annotations

from app.agents.base import AgentContext, BaseAgent
from app.simulation.digital_twin import run_network_simulation


class DigitalTwinSimulationAgent(BaseAgent):
    name = "digital_twin_simulation_agent"

    def run(self, context: AgentContext) -> dict:
        return run_network_simulation(
            stations=context.payload.get("stations", []),
            tankers=context.payload.get("tankers", []),
            dispatch_plan=context.payload.get("dispatch_plan", []),
            simulate_minutes_ahead=context.payload.get("simulate_minutes_ahead", 180),
        )

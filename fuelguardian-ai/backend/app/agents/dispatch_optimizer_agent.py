from __future__ import annotations

from app.agents.base import AgentContext, BaseAgent
from app.services.optimizer import optimize_dispatch_plan


class DispatchOptimizerAgent(BaseAgent):
    name = "dispatch_optimizer_agent"

    def run(self, context: AgentContext) -> dict:
        dispatch_plan = optimize_dispatch_plan(
            tankers=context.payload.get("tankers", []),
            stations=context.payload.get("stations", []),
            depots=context.payload.get("depots", []),
            stockout_risk=context.payload.get("stockout_risk", []),
        )
        return {"dispatch_plan": dispatch_plan}

from __future__ import annotations

from app.agents.base import AgentContext, BaseAgent


class CriticalInfrastructureAgent(BaseAgent):
    name = "critical_infrastructure_agent"

    def run(self, context: AgentContext) -> dict:
        risk_items = context.payload.get("stockout_risk", [])
        critical_types = {"hospital", "airport", "emergency"}

        prioritized = sorted(
            risk_items,
            key=lambda item: (
                0 if item.get("station_type") in critical_types else 1,
                item.get("time_to_stockout_hours", 999),
            ),
        )

        return {
            "critical_priorities": prioritized[:8],
            "critical_first": [p for p in prioritized if p.get("station_type") in critical_types],
        }

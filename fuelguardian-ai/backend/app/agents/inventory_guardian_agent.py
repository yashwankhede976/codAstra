from __future__ import annotations

from app.agents.base import AgentContext, BaseAgent


class InventoryGuardianAgent(BaseAgent):
    name = "inventory_guardian_agent"

    def run(self, context: AgentContext) -> dict:
        stations = context.payload.get("stations", [])
        demand_spike_pct = context.payload.get("demand_spike_pct", 0.0)
        risk = []

        for station in stations:
            hourly_burn = station["avg_hourly_consumption_litres"] * (1 + demand_spike_pct / 100)
            if hourly_burn <= 0:
                tts = 999
            else:
                tts = station["inventory_litres"] / hourly_burn

            risk_level = "critical" if tts < 6 else "high" if tts < 12 else "normal"
            risk.append(
                {
                    "station_id": station["station_id"],
                    "name": station["name"],
                    "time_to_stockout_hours": round(tts, 2),
                    "risk_level": risk_level,
                    "station_type": station["station_type"],
                }
            )

        risk.sort(key=lambda x: x["time_to_stockout_hours"])
        return {
            "stockout_risk": risk,
            "critical_count": len([r for r in risk if r["risk_level"] == "critical"]),
        }

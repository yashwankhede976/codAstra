from __future__ import annotations

import random

from app.agents.base import AgentContext, BaseAgent


class SignalIntelligenceAgent(BaseAgent):
    name = "signal_intelligence_agent"

    def run(self, context: AgentContext) -> dict:
        weather_severity = 0.85 if context.payload.get("include_weather_event", True) else 0.2
        road_block = context.payload.get("include_road_block", True)
        tanker_breakdown = context.payload.get("include_breakdown", True)

        disruption_probability = min(
            0.98,
            0.25
            + weather_severity * 0.45
            + (0.2 if road_block else 0.0)
            + (0.1 if tanker_breakdown else 0.0),
        )

        affected_routes = [
            "NH48-Mumbai-Pune Link",
            "Eastern Express Corridor",
            "Sion-Panvel Freight Route",
        ]

        return {
            "disruption_probability": round(disruption_probability, 3),
            "affected_routes": affected_routes,
            "predicted_affected_stations": 6 + random.randint(0, 2),
            "signals": [
                {
                    "source": "weather",
                    "event": "heavy_rainfall",
                    "severity": weather_severity,
                },
                {
                    "source": "traffic",
                    "event": "highway_blocked",
                    "severity": 0.92 if road_block else 0.15,
                },
                {
                    "source": "fleet",
                    "event": "tanker_breakdown",
                    "severity": 0.87 if tanker_breakdown else 0.05,
                },
            ],
        }

from __future__ import annotations

import math


def _distance_km(a_lat: float, a_lng: float, b_lat: float, b_lng: float) -> float:
    return math.sqrt((a_lat - b_lat) ** 2 + (a_lng - b_lng) ** 2) * 111


def optimize_dispatch_plan(
    tankers: list[dict],
    stations: list[dict],
    depots: list[dict],
    stockout_risk: list[dict],
) -> list[dict]:
    high_risk = [s for s in stockout_risk if s.get("risk_level") in {"critical", "high"}]
    station_lookup = {s["station_id"]: s for s in stations}

    plan: list[dict] = []
    available_tankers = [t for t in tankers if t.get("status") == "idle"]

    for risk in high_risk:
        station = station_lookup.get(risk["station_id"])
        if not station or not available_tankers:
            continue

        nearest_tanker = min(
            available_tankers,
            key=lambda t: _distance_km(
                t["lat"],
                t["lng"],
                station["lat"],
                station["lng"],
            ),
        )

        nearest_depot = min(
            depots,
            key=lambda d: _distance_km(
                d["lat"],
                d["lng"],
                station["lat"],
                station["lng"],
            ),
        )

        dispatch_qty = min(
            nearest_tanker.get("capacity_litres", 0),
            max(0.0, 8 * station.get("avg_hourly_consumption_litres", 0)),
        )

        plan.append(
            {
                "tanker_id": nearest_tanker["tanker_id"],
                "station_id": station["station_id"],
                "from_depot": nearest_depot["depot_id"],
                "dispatch_litres": round(dispatch_qty, 2),
                "eta_minutes": int(
                    _distance_km(
                        nearest_tanker["lat"],
                        nearest_tanker["lng"],
                        station["lat"],
                        station["lng"],
                    )
                    / 35
                    * 60
                ),
                "priority": risk.get("risk_level"),
            }
        )

        available_tankers = [t for t in available_tankers if t["tanker_id"] != nearest_tanker["tanker_id"]]

    return plan

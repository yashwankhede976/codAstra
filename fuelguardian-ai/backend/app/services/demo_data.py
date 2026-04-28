from __future__ import annotations

from datetime import datetime


def mumbai_demo_payload() -> dict:
    depots = [
        {
            "depot_id": "D-MUM-01",
            "name": "Navi Mumbai Depot",
            "lat": 19.0330,
            "lng": 73.0297,
            "capacity_litres": 2_000_000,
            "available_litres": 1_600_000,
        },
        {
            "depot_id": "D-MUM-02",
            "name": "Thane Reserve Depot",
            "lat": 19.2183,
            "lng": 72.9781,
            "capacity_litres": 1_200_000,
            "available_litres": 700_000,
        },
    ]

    stations = [
        {
            "station_id": "S-001",
            "name": "Bandra General Station",
            "lat": 19.0607,
            "lng": 72.8365,
            "station_type": "retail",
            "inventory_litres": 18000,
            "avg_hourly_consumption_litres": 1700,
        },
        {
            "station_id": "S-002",
            "name": "Mumbai City Hospital",
            "lat": 18.9750,
            "lng": 72.8258,
            "station_type": "hospital",
            "inventory_litres": 9200,
            "avg_hourly_consumption_litres": 1400,
        },
        {
            "station_id": "S-003",
            "name": "CSM Airport Services",
            "lat": 19.0896,
            "lng": 72.8656,
            "station_type": "airport",
            "inventory_litres": 26000,
            "avg_hourly_consumption_litres": 2800,
        },
        {
            "station_id": "S-004",
            "name": "Panvel Emergency Hub",
            "lat": 18.9894,
            "lng": 73.1175,
            "station_type": "emergency",
            "inventory_litres": 7400,
            "avg_hourly_consumption_litres": 1200,
        },
        {
            "station_id": "S-005",
            "name": "Andheri Retail",
            "lat": 19.1136,
            "lng": 72.8697,
            "station_type": "retail",
            "inventory_litres": 14000,
            "avg_hourly_consumption_litres": 1500,
        },
        {
            "station_id": "S-006",
            "name": "Kurla Industrial",
            "lat": 19.0728,
            "lng": 72.8826,
            "station_type": "industrial",
            "inventory_litres": 11000,
            "avg_hourly_consumption_litres": 1600,
        },
    ]

    tankers = [
        {
            "tanker_id": "T-01",
            "capacity_litres": 18000,
            "current_load_litres": 16000,
            "lat": 19.0510,
            "lng": 73.0100,
            "status": "idle",
        },
        {
            "tanker_id": "T-02",
            "capacity_litres": 20000,
            "current_load_litres": 12000,
            "lat": 19.1700,
            "lng": 72.9500,
            "status": "idle",
        },
        {
            "tanker_id": "T-03",
            "capacity_litres": 15000,
            "current_load_litres": 15000,
            "lat": 19.0200,
            "lng": 72.9100,
            "status": "en_route",
        },
        {
            "tanker_id": "T-04",
            "capacity_litres": 16000,
            "current_load_litres": 8000,
            "lat": 19.0100,
            "lng": 72.9900,
            "status": "broken_down",
        },
    ]

    return {
        "scenario_name": "Monsoon Crisis in Mumbai",
        "city": "Mumbai",
        "demand_spike_pct": 35.0,
        "include_breakdown": True,
        "include_road_block": True,
        "include_weather_event": True,
        "simulate_minutes_ahead": 180,
        "autonomous_execution": True,
        "depots": depots,
        "stations": stations,
        "tankers": tankers,
        "created_at": datetime.utcnow().isoformat(),
    }

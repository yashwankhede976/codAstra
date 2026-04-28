# FuelGuardian AI

FuelGuardian AI is an agentic supply chain resilience platform for fuel and gas logistics.

It predicts disruptions, runs digital twin simulations, and autonomously recovers delivery networks with collaborating AI agents.

## Monorepo Structure

- backend: FastAPI control tower, AI orchestration, optimization, simulation
- flutter_app: Flutter 3 mobile control tower (Material 3, Riverpod, GoRouter)
- firestore_schema.md: Firestore collections and field design
- api_endpoints.md: backend endpoint contract
- agent_orchestration_design.md: agent system design
- architecture_presentation.md: presentation-ready architecture narrative
- deployment_guide.md: setup and deployment runbook

## Backend Quick Start

1. cd backend
2. python -m venv .venv
3. .venv\Scripts\activate
4. pip install -r requirements.txt
5. copy .env.example .env
6. uvicorn app.main:app --reload --host 0.0.0.0 --port 8000

Open:
- http://localhost:8000/docs
- http://localhost:8000/control-tower/demo

## Flutter Quick Start

1. cd flutter_app
2. flutter pub get
3. flutter run

## Mandatory Stack Coverage

- Flutter 3, Material 3, Riverpod, GoRouter, Google Maps Flutter, fl_chart
- FastAPI, Pydantic, Uvicorn
- LangGraph, CrewAI, Gemini API hooks
- OR-Tools, NetworkX-ready simulation and optimization patterns, XGBoost dependency
- Firebase Auth, Firestore, FCM, Analytics, Storage dependencies
- Google Maps Routes, Places, Geocoding, Vertex AI/Gemini integration hooks

## Demo Scenario

Monsoon Crisis in Mumbai:
- Heavy rainfall
- Highway blocked
- Tanker T-04 breaks down
- Demand +35%
- Hospital station critical

Expected behavior:
- Rapid disruption detection
- Predicted affected stations
- Autonomous rerouting and backup depot diversion
- Critical delivery prioritization
- Stockout prevention

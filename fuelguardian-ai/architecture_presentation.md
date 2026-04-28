# FuelGuardian AI - Presentation Architecture

## Vision
FuelGuardian AI creates a self-healing fuel logistics network by predicting disruptions and autonomously recovering supply continuity.

## Architecture Layers
- Experience Layer: Flutter Control Tower (Dashboard, Live Map, Alerts, Simulation Lab)
- Decision Layer: Multi-Agent AI (LangGraph + CrewAI + Gemini)
- Optimization Layer: OR-Tools + NetworkX + XGBoost
- Platform Layer: FastAPI + Firebase + Google Maps APIs

## High-Level Diagram (Mermaid)
```mermaid
flowchart LR
  A[Live Data Sources] --> B[Signal Intelligence Agent]
  B --> C[Inventory Guardian Agent]
  C --> D[Critical Infrastructure Agent]
  D --> E[Dispatch Optimizer Agent]
  E --> F[Digital Twin Simulation Agent]
  F --> G[Master Orchestrator Agent]
  G --> H[FastAPI Control Tower]
  H --> I[Flutter Mobile App]
  G --> J[Firestore + Audit Logs]
  H --> K[FCM Notifications]
```

## Monsoon Crisis in Mumbai Flow
1. Rainfall and traffic signals spike disruption risk.
2. Tanker T-04 breakdown increases dispatch pressure.
3. Hospital station enters critical stockout window.
4. Optimizer reroutes nearest healthy tanker and backup depot.
5. Simulation validates zero-stockout future state.
6. Orchestrator executes autonomous recovery and notifies stakeholders.

## KPI Story
- Stockouts Prevented
- Delay Reduction
- Route Efficiency Gain
- Critical Deliveries Secured
- Recovery Time
- Network Health Score

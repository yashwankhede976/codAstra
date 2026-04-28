# Agent Orchestration Design

## Agents
1. Signal Intelligence Agent
2. Inventory Guardian Agent
3. Dispatch Optimizer Agent
4. Critical Infrastructure Agent
5. Digital Twin Simulation Agent
6. Master Orchestrator Agent

## Execution Graph
1. Signal Intelligence detects disruption probability from weather, traffic, and fleet events.
2. Inventory Guardian estimates time-to-stockout and risk classes.
3. Critical Infrastructure Agent reorders queue to prioritize hospital, airport, and emergency stations.
4. Dispatch Optimizer Agent computes tanker-to-station assignments and reroutes.
5. Digital Twin Simulation Agent projects future inventory and resilience KPIs.
6. Master Orchestrator Agent compiles recommendation and autonomous actions.

## LangGraph Mapping
- Nodes:
  - signal_node
  - inventory_node
  - critical_node
  - dispatch_node
  - twin_node
  - summary_node
- Edges:
  - signal -> inventory -> critical -> dispatch -> twin -> summary

## CrewAI Mapping
- Crew roles:
  - Intelligence Analyst
  - Inventory Risk Analyst
  - Dispatch Planner
  - Critical Service Commander
  - Simulation Specialist
  - Orchestrator

## Autonomy Policies
- If critical_count > 0 and disruption_probability > 0.7:
  - auto-enable Crisis Mode
  - lock first dispatch slots for critical infrastructure
  - send push notifications to stakeholders

## Feedback Loop
- Persist all outcomes in audit_logs and simulations.
- Use historical outcomes to retrain disruption and stockout models.

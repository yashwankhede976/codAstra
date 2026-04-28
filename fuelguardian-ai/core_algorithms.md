# Core Algorithms

## 1. Disruption Probability Estimation
Signal Intelligence Agent computes weighted disruption probability:

P(disruption) = base + weather_weight * weather_severity + road_block_weight + fleet_failure_weight

Output:
- disruption_probability (0 to 1)
- affected routes
- predicted affected stations

## 2. Time-to-Stockout Prediction
Inventory Guardian Agent computes:

time_to_stockout_hours = inventory_litres / (avg_hourly_consumption_litres * (1 + demand_spike_pct/100))

Risk bands:
- critical: < 6h
- high: < 12h
- normal: >= 12h

## 3. Dispatch Optimization
Dispatch Optimizer Agent uses nearest-feasible assignment:
- Select high-risk stations
- For each station, choose nearest idle tanker
- Choose nearest depot to station
- Dispatch amount = min(tanker_capacity, 8-hour consumption requirement)

This is hackathon-friendly and can be swapped for full OR-Tools VRP model.

## 4. Critical Infrastructure Prioritization
Critical Infrastructure Agent sorts by:
1. station_type in {hospital, airport, emergency}
2. lowest time_to_stockout

## 5. Digital Twin Projection
For each station over horizon h hours:

projected_inventory = current_inventory + incoming_dispatch - (hourly_burn * h)

Outputs:
- projected stockout boolean
- stockouts_prevented
- recovery metrics and network health score

## 6. Autonomous Recovery Policy
Trigger crisis mode when:
- disruption_probability > 0.7
- critical_count > 0

Actions:
- assign nearest healthy tanker
- divert backup from alternate depot
- lock dispatch priority for critical stations
- emit push notifications and audit logs

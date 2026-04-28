# Firestore Schema - FuelGuardian AI

## Collections

### users
- uid: string
- name: string
- email: string
- role: string (admin, dispatcher, analyst)
- city: string
- created_at: timestamp

### depots
- depot_id: string
- name: string
- geo: geopoint
- capacity_litres: number
- available_litres: number
- status: string
- updated_at: timestamp

### stations
- station_id: string
- name: string
- geo: geopoint
- station_type: string (retail, hospital, airport, emergency, industrial)
- inventory_litres: number
- avg_hourly_consumption_litres: number
- priority_level: string
- updated_at: timestamp

### tankers
- tanker_id: string
- driver_name: string
- capacity_litres: number
- current_load_litres: number
- current_location: geopoint
- status: string
- health_score: number
- updated_at: timestamp

### deliveries
- delivery_id: string
- tanker_id: string
- station_id: string
- depot_id: string
- litres: number
- eta_minutes: number
- status: string
- created_at: timestamp

### alerts
- alert_id: string
- type: string
- severity: string
- title: string
- description: string
- station_id: string?
- tanker_id: string?
- created_at: timestamp

### disruptions
- disruption_id: string
- source: string
- category: string
- severity: number
- location_hint: string
- metadata: map
- created_at: timestamp

### recommendations
- recommendation_id: string
- run_id: string
- action: string
- rationale: string
- priority: string
- confidence: number
- executed: boolean
- created_at: timestamp

### simulations
- simulation_id: string
- run_id: string
- scenario_name: string
- parameters: map
- outcomes: map
- created_at: timestamp

### audit_logs
- log_id: string
- actor: string (agent or user)
- action: string
- details: map
- status: string
- created_at: timestamp

## Suggested Indexes
- stations: priority_level ASC, inventory_litres ASC
- tankers: status ASC, updated_at DESC
- alerts: severity ASC, created_at DESC
- recommendations: run_id ASC, created_at DESC
- deliveries: status ASC, eta_minutes ASC

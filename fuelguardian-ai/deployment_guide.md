# Deployment Guide - FuelGuardian AI

## 1. Backend Deployment (FastAPI)
1. Create virtual environment.
2. Install backend requirements.
3. Set environment variables from backend/.env.example.
4. Run: uvicorn app.main:app --reload --host 0.0.0.0 --port 8000

## 2. Flutter App Setup
1. Install Flutter 3.x and Android/iOS toolchains.
2. In flutter_app, run flutter pub get.
3. Configure Firebase for Android and iOS using flutterfire configure.
4. Add Google Maps API keys to AndroidManifest.xml and AppDelegate.
5. Run flutter run.

## 3. Firebase Setup
1. Enable Authentication (Email/Password).
2. Create Firestore database in production mode.
3. Enable Cloud Messaging and Analytics.
4. Add Firestore rules for role-based access.
5. Create collections listed in firestore_schema.md.

## 4. Google APIs
Enable in Google Cloud Project:
- Maps SDK for Android/iOS
- Routes API
- Places API
- Geocoding API
- Vertex AI / Gemini API

## 5. Production Hardening
- Add OAuth based service-to-service auth for backend APIs.
- Add retry/circuit breaker for external APIs.
- Deploy FastAPI with Cloud Run or GKE.
- Use Cloud Scheduler + Pub/Sub for periodic simulation sweeps.
- Store secrets in Secret Manager.

## 6. Hackathon Demo Script
1. Start backend and app.
2. Open Dashboard and Alerts Center.
3. Trigger GET /control-tower/demo.
4. Show hospital station entering critical zone.
5. Show reroute and recovery metrics updating.

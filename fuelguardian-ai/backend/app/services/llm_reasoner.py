from __future__ import annotations

from app.core.config import get_settings


def summarize_decision_with_gemini(
    city: str,
    disruption_probability: float,
    critical_count: int,
    simulation: dict,
) -> str:
    settings = get_settings()

    fallback = (
        f"FuelGuardian predicts disruption risk {disruption_probability:.0%} in {city}. "
        f"Critical stations flagged: {critical_count}. "
        f"Simulated stockouts prevented: {simulation.get('stockouts_prevented', 0)}. "
        "Autonomous rerouting prioritized hospitals and emergency corridors."
    )

    if not settings.gemini_api_key:
        return fallback

    try:
        import google.generativeai as genai

        genai.configure(api_key=settings.gemini_api_key)
        model = genai.GenerativeModel("gemini-1.5-flash")
        prompt = (
            "You are the Master Orchestrator Agent for fuel logistics resilience. "
            f"City: {city}. Disruption probability: {disruption_probability:.2f}. "
            f"Critical stations: {critical_count}. "
            f"Simulation metrics: {simulation}. "
            "Return a concise executive summary in 4 bullet points."
        )
        response = model.generate_content(prompt)
        return response.text or fallback
    except Exception:
        return fallback

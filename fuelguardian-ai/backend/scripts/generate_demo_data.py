import json
from pathlib import Path

from app.services.demo_data import mumbai_demo_payload


if __name__ == "__main__":
    payload = mumbai_demo_payload()
    out = Path(__file__).resolve().parents[1] / "demo_data.json"
    out.write_text(json.dumps(payload, indent=2), encoding="utf-8")
    print(f"Demo data written to {out}")

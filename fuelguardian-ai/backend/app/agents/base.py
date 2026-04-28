from __future__ import annotations

from abc import ABC, abstractmethod
from dataclasses import dataclass
from datetime import datetime


@dataclass(slots=True)
class AgentContext:
    run_id: str
    city: str
    now: datetime
    payload: dict


class BaseAgent(ABC):
    name: str = "base_agent"

    @abstractmethod
    def run(self, context: AgentContext) -> dict:
        raise NotImplementedError

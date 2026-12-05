"""Local LLM client (Ollama). Free, open models; nothing leaves the machine.

Every caller treats this as optional: if it is off, slow or returns something invalid,
the rule-based answer is used and the user never notices.
"""
import json
from typing import Optional, Protocol

from app.config import settings


class JsonLLM(Protocol):
    def chat_json(self, system: str, user: str, schema: dict) -> dict: ...


class OllamaClient:
    def __init__(self, base_url: str, model: str, timeout: float = 20.0):
        self.base_url = base_url.rstrip("/")
        self.model = model
        self.timeout = timeout

    def chat_json(self, system: str, user: str, schema: dict) -> dict:
        import httpx  # imported here so the rest of the service works without it

        payload = {
            "model": self.model,
            "messages": [
                {"role": "system", "content": system},
                {"role": "user", "content": user},
            ],
            "stream": False,
            "format": schema,                 # Ollama constrains the output to this JSON schema
            "options": {"temperature": 0},
        }
        r = httpx.post(
            f"{self.base_url}/api/chat",
            json=payload,
            timeout=httpx.Timeout(self.timeout, connect=2.0),
        )
        r.raise_for_status()
        return json.loads(r.json()["message"]["content"])


def get_llm() -> Optional[JsonLLM]:
    """FastAPI dependency. Tests replace it with a fake."""
    if not settings.llm_enabled:
        return None
    return OllamaClient(settings.ollama_base_url, settings.ollama_model, settings.llm_timeout_seconds)

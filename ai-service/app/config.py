from pydantic_settings import BaseSettings, SettingsConfigDict


class Settings(BaseSettings):
    app_name: str = "uswah-ai-service"
    app_version: str = "0.2.0"
    environment: str = "dev"

    # Local open model served by Ollama. Nothing leaves the machine.
    # If Ollama is off or too slow, every endpoint falls back to fixed rules.
    llm_enabled: bool = True
    ollama_base_url: str = "http://localhost:11434"
    ollama_model: str = "gemma3:4b"
    llm_timeout_seconds: float = 20.0

    model_config = SettingsConfigDict(env_file=".env", extra="ignore")


settings = Settings()

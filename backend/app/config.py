from pydantic_settings import BaseSettings


class Settings(BaseSettings):
    # PostgreSQL
    database_url: str = "postgresql+asyncpg://askdb:askdb_secret@postgres:5432/askdb"
    database_url_sync: str = "postgresql://askdb:askdb_secret@postgres:5432/askdb"

    # Ollama
    ollama_base_url: str = "http://ollama:11434"
    ollama_model: str = "codellama:7b"

    class Config:
        env_file = ".env"


settings = Settings()

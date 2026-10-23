from fastapi import APIRouter

from app.config import settings
from app.schemas import HealthResponse

router = APIRouter(tags=["health"])


@router.get("/health", response_model=HealthResponse)
def health() -> HealthResponse:
    # "UP" matches the liveness convention in docs/openapi.yaml.
    return HealthResponse(
        status="UP",
        service=settings.app_name,
        version=settings.app_version,
    )
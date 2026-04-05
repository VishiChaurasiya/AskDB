from fastapi import APIRouter

from app.models import SchemaTable
from app.database import get_schema_tables

router = APIRouter()


@router.get("/schema", response_model=list[SchemaTable])
async def get_schema():
    """Return database schema for the frontend explorer."""
    return await get_schema_tables()

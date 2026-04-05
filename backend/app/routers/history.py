from fastapi import APIRouter
from sqlalchemy import text

from app.models import HistoryItem
from app.database import async_session

router = APIRouter()


@router.get("/history", response_model=list[HistoryItem])
async def get_history():
    """Return the last 50 query history entries."""
    async with async_session() as session:
        result = await session.execute(
            text("SELECT id, question, sql_query, result_summary, chart_type, created_at FROM query_history ORDER BY created_at DESC LIMIT 50")
        )
        rows = result.fetchall()

    return [
        HistoryItem(
            id=row[0],
            question=row[1],
            sql_query=row[2],
            result_summary=row[3],
            chart_type=row[4],
            created_at=row[5],
        )
        for row in rows
    ]

import logging

from fastapi import APIRouter
from sqlalchemy import text

from app.models import QueryRequest, QueryResponse
from app.agent.graph import agent
from app.database import async_session

logger = logging.getLogger(__name__)
router = APIRouter()


@router.post("/query", response_model=QueryResponse)
async def ask_question(request: QueryRequest):
    """Process a natural language question and return SQL results."""
    initial_state = {
        "question": request.question,
        "schema_context": "",
        "sql_query": "",
        "is_valid": False,
        "validation_error": "",
        "columns": [],
        "rows": [],
        "answer_text": "",
        "chart_type": None,
        "error": None,
        "retry_count": 0,
    }

    try:
        result = await agent.ainvoke(initial_state)
    except Exception as e:
        logger.error(f"Agent execution failed: {e}")
        return QueryResponse(
            question=request.question,
            error=f"Agent error: {str(e)}",
        )

    # Build response
    response = QueryResponse(
        question=request.question,
        sql=result.get("sql_query"),
        columns=result.get("columns", []),
        rows=result.get("rows", []),
        answer_text=result.get("answer_text", ""),
        chart_type=result.get("chart_type"),
        error=result.get("error") or result.get("validation_error") or None,
    )

    # Save to history if successful
    if not response.error and response.sql:
        try:
            summary = response.answer_text[:500] if response.answer_text else None
            async with async_session() as session:
                await session.execute(
                    text("""
                        INSERT INTO query_history (question, sql_query, result_summary, chart_type)
                        VALUES (:question, :sql, :summary, :chart_type)
                    """),
                    {
                        "question": request.question,
                        "sql": response.sql,
                        "summary": summary,
                        "chart_type": response.chart_type,
                    },
                )
                await session.commit()
        except Exception as e:
            logger.error(f"Failed to save history: {e}")

    return response

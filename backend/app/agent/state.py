from typing import Any, TypedDict


class AgentState(TypedDict, total=False):
    question: str
    schema_context: str
    sql_query: str
    is_valid: bool
    validation_error: str
    columns: list[str]
    rows: list[list[Any]]
    answer_text: str
    chart_type: str | None
    error: str | None
    retry_count: int

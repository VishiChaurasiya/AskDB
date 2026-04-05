from pydantic import BaseModel
from datetime import datetime
from typing import Any


class QueryRequest(BaseModel):
    question: str


class QueryResponse(BaseModel):
    question: str
    sql: str | None = None
    columns: list[str] = []
    rows: list[list[Any]] = []
    answer_text: str = ""
    chart_type: str | None = None
    error: str | None = None


class HistoryItem(BaseModel):
    id: int
    question: str
    sql_query: str | None = None
    result_summary: str | None = None
    chart_type: str | None = None
    created_at: datetime


class SchemaColumn(BaseModel):
    column_name: str
    data_type: str
    is_nullable: bool
    default: str | None = None


class SchemaTable(BaseModel):
    table_name: str
    columns: list[SchemaColumn]

import re
import logging

from langchain_ollama import ChatOllama
from langchain_core.messages import HumanMessage, SystemMessage

from app.agent.state import AgentState
from app.config import settings
from app.database import execute_raw_sql, get_schema_info
from app.utils.sql_validator import validate_sql
from app.utils.chart_advisor import suggest_chart_type

logger = logging.getLogger(__name__)

llm = ChatOllama(
    base_url=settings.ollama_base_url,
    model=settings.ollama_model,
    temperature=0,
)


async def introspect_schema(state: AgentState) -> AgentState:
    """Fetch database schema and add it to state as context for the LLM."""
    try:
        schema_text = await get_schema_info()
        return {**state, "schema_context": schema_text}
    except Exception as e:
        logger.error(f"Schema introspection failed: {e}")
        return {**state, "error": f"Failed to read database schema: {e}"}


async def generate_sql(state: AgentState) -> AgentState:
    """Use the LLM to generate a SQL query from the user's natural language question."""
    question = state["question"]
    schema_context = state.get("schema_context", "")
    retry_count = state.get("retry_count", 0)
    previous_error = state.get("error")

    system_prompt = f"""You are a PostgreSQL SQL expert. Your job is to convert natural language questions into SQL queries.

Given the database schema below, write a single PostgreSQL SELECT query that answers the user's question.

{schema_context}

Rules:
- Write ONLY a single SELECT query
- Do NOT use DROP, DELETE, UPDATE, INSERT, ALTER, TRUNCATE, or CREATE
- Use proper PostgreSQL syntax
- Use JOINs when data spans multiple tables
- Use aggregate functions (COUNT, SUM, AVG, etc.) when appropriate
- Always alias aggregated columns with meaningful names
- Limit results to 100 rows maximum unless the user asks for a specific count
- Return ONLY the SQL query, no explanations or markdown formatting"""

    user_prompt = question
    if retry_count > 0 and previous_error:
        user_prompt += f"\n\n(Previous attempt failed with error: {previous_error}. Please fix the query.)"

    try:
        response = await llm.ainvoke([
            SystemMessage(content=system_prompt),
            HumanMessage(content=user_prompt),
        ])
        raw_sql = response.content.strip()

        # Extract SQL from markdown code blocks if present
        sql_match = re.search(r'```(?:sql)?\s*(.*?)\s*```', raw_sql, re.DOTALL)
        if sql_match:
            raw_sql = sql_match.group(1).strip()

        # Remove any leading/trailing non-SQL text
        lines = raw_sql.split('\n')
        sql_lines = []
        capture = False
        for line in lines:
            stripped = line.strip().upper()
            if stripped.startswith(('SELECT', 'WITH')):
                capture = True
            if capture:
                sql_lines.append(line)

        sql = '\n'.join(sql_lines) if sql_lines else raw_sql
        sql = sql.rstrip(';').strip() + ';'

        return {**state, "sql_query": sql, "error": None}
    except Exception as e:
        logger.error(f"SQL generation failed: {e}")
        return {**state, "error": f"Failed to generate SQL: {e}"}


async def validate_sql_node(state: AgentState) -> AgentState:
    """Validate the generated SQL for safety."""
    sql = state.get("sql_query", "")
    is_valid, error_msg = validate_sql(sql)
    return {**state, "is_valid": is_valid, "validation_error": error_msg}


async def execute_query(state: AgentState) -> AgentState:
    """Execute the validated SQL against the database."""
    sql = state.get("sql_query", "")
    try:
        result = await execute_raw_sql(sql)
        # Convert any non-serializable types to strings
        serialized_rows = []
        for row in result["rows"]:
            serialized_rows.append([
                str(v) if not isinstance(v, (int, float, str, bool, type(None))) else v
                for v in row
            ])
        return {
            **state,
            "columns": result["columns"],
            "rows": serialized_rows,
            "error": None,
        }
    except Exception as e:
        logger.error(f"Query execution failed: {e}")
        retry_count = state.get("retry_count", 0)
        return {**state, "error": str(e), "retry_count": retry_count + 1}


async def format_response(state: AgentState) -> AgentState:
    """Generate a rule-based natural language summary (no LLM call for speed)."""
    question = state["question"]
    columns = state.get("columns", [])
    rows = state.get("rows", [])
    total_rows = len(rows)

    if total_rows == 0:
        answer = "No results found for your query."
    elif total_rows == 1 and len(columns) == 1:
        answer = f"The answer is: {rows[0][0]}"
    elif total_rows == 1 and len(columns) == 2:
        answer = f"{columns[0]}: {rows[0][0]} — {columns[1]}: {rows[0][1]}"
    elif total_rows == 1:
        parts = [f"{columns[i]}: {rows[0][i]}" for i in range(min(len(columns), 5))]
        answer = "Result: " + ", ".join(parts)
    else:
        answer = f"Found {total_rows} result{'s' if total_rows != 1 else ''} across {len(columns)} column{'s' if len(columns) != 1 else ''}."
        if total_rows <= 5:
            top_entries = [str(row[0]) for row in rows[:5]]
            answer += f" Top entries: {', '.join(top_entries)}."

    return {**state, "answer_text": answer}


async def suggest_chart(state: AgentState) -> AgentState:
    """Suggest an appropriate chart type based on the query results."""
    columns = state.get("columns", [])
    rows = state.get("rows", [])
    chart_type = suggest_chart_type(columns, rows)
    return {**state, "chart_type": chart_type}

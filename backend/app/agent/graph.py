from langgraph.graph import StateGraph, END

from app.agent.state import AgentState
from app.agent.nodes import (
    introspect_schema,
    generate_sql,
    validate_sql_node,
    execute_query,
    format_response,
    suggest_chart,
)

MAX_RETRIES = 2


def route_after_validation(state: AgentState) -> str:
    if state.get("is_valid"):
        return "execute_query"
    return END


def route_after_execution(state: AgentState) -> str:
    if state.get("error"):
        if state.get("retry_count", 0) < MAX_RETRIES:
            return "generate_sql"
        return END
    return "format_response"


def route_after_schema(state: AgentState) -> str:
    if state.get("error"):
        return END
    return "generate_sql"


def build_graph() -> StateGraph:
    graph = StateGraph(AgentState)

    # Add nodes
    graph.add_node("introspect_schema", introspect_schema)
    graph.add_node("generate_sql", generate_sql)
    graph.add_node("validate_sql", validate_sql_node)
    graph.add_node("execute_query", execute_query)
    graph.add_node("format_response", format_response)
    graph.add_node("suggest_chart", suggest_chart)

    # Set entry point
    graph.set_entry_point("introspect_schema")

    # Add edges
    graph.add_conditional_edges("introspect_schema", route_after_schema)
    graph.add_edge("generate_sql", "validate_sql")
    graph.add_conditional_edges("validate_sql", route_after_validation)
    graph.add_conditional_edges("execute_query", route_after_execution)
    graph.add_edge("format_response", "suggest_chart")
    graph.add_edge("suggest_chart", END)

    return graph.compile()


# Singleton compiled graph
agent = build_graph()

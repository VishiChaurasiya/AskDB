from datetime import date, datetime
from decimal import Decimal


def suggest_chart_type(columns: list[str], rows: list[list]) -> str | None:
    """Suggest a chart type based on the shape and types of the query results.

    Returns: "bar", "line", "pie", or None (table only).
    """
    if not rows or not columns:
        return None

    if len(columns) < 2:
        return None

    if len(rows) < 2:
        return None

    if len(rows) > 50:
        return "bar"

    first_col_values = [row[0] for row in rows if row[0] is not None]
    second_col_values = [row[1] for row in rows if len(row) > 1 and row[1] is not None]

    first_is_temporal = _is_temporal(first_col_values)
    second_is_numeric = _is_numeric(second_col_values)

    if not second_is_numeric:
        numeric_col_idx = _find_numeric_column(rows, columns)
        if numeric_col_idx is None:
            return None
        second_is_numeric = True

    if first_is_temporal and second_is_numeric:
        return "line"

    if len(rows) <= 7 and second_is_numeric and len(columns) == 2:
        return "pie"

    if second_is_numeric:
        return "bar"

    return None


def _is_numeric(values: list) -> bool:
    if not values:
        return False
    for v in values:
        if not isinstance(v, (int, float, Decimal)):
            return False
    return True


def _is_temporal(values: list) -> bool:
    if not values:
        return False
    for v in values:
        if not isinstance(v, (date, datetime)):
            if isinstance(v, str):
                try:
                    datetime.fromisoformat(v.replace('Z', '+00:00'))
                except (ValueError, AttributeError):
                    return False
            else:
                return False
    return True


def _find_numeric_column(rows: list[list], columns: list[str]) -> int | None:
    for col_idx in range(1, len(columns)):
        values = [row[col_idx] for row in rows if row[col_idx] is not None]
        if values and _is_numeric(values):
            return col_idx
    return None

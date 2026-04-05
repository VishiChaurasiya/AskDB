import re


FORBIDDEN_KEYWORDS = [
    "DROP", "DELETE", "UPDATE", "INSERT", "ALTER", "TRUNCATE",
    "CREATE", "GRANT", "REVOKE", "EXEC", "EXECUTE",
    "INTO OUTFILE", "LOAD_FILE", "COPY",
]


def validate_sql(sql: str) -> tuple[bool, str]:
    """Validate that SQL is a safe SELECT-only query.

    Returns (is_valid, error_message).
    """
    if not sql or not sql.strip():
        return False, "Empty SQL query"

    cleaned = re.sub(r'--.*$', '', sql, flags=re.MULTILINE)
    cleaned = re.sub(r'/\*.*?\*/', '', cleaned, flags=re.DOTALL)
    cleaned = cleaned.strip().rstrip(';').strip()

    upper = cleaned.upper()

    if not upper.startswith("SELECT") and not upper.startswith("WITH"):
        return False, "Only SELECT queries are allowed"

    for keyword in FORBIDDEN_KEYWORDS:
        pattern = r'\b' + keyword + r'\b'
        if re.search(pattern, upper):
            return False, f"Forbidden keyword detected: {keyword}"

    if ';' in cleaned:
        return False, "Multiple statements are not allowed"

    return True, ""

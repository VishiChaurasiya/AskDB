from sqlalchemy.ext.asyncio import AsyncSession, create_async_engine, async_sessionmaker
from sqlalchemy import text

from app.config import settings

engine = create_async_engine(settings.database_url, echo=False, pool_size=10, max_overflow=20)
async_session = async_sessionmaker(engine, class_=AsyncSession, expire_on_commit=False)


async def get_db() -> AsyncSession:
    async with async_session() as session:
        yield session


async def execute_raw_sql(query: str) -> dict:
    """Execute a raw SQL query and return columns + rows."""
    async with async_session() as session:
        result = await session.execute(text(query))
        columns = list(result.keys())
        rows = [list(row) for row in result.fetchall()]
        return {"columns": columns, "rows": rows}


async def get_schema_info() -> str:
    """Introspect database schema and return as formatted text for LLM context."""
    query = """
    SELECT
        t.table_name,
        c.column_name,
        c.data_type,
        c.is_nullable,
        tc.constraint_type,
        ccu.table_name AS foreign_table,
        ccu.column_name AS foreign_column
    FROM information_schema.tables t
    JOIN information_schema.columns c
        ON t.table_name = c.table_name AND t.table_schema = c.table_schema
    LEFT JOIN information_schema.key_column_usage kcu
        ON c.table_name = kcu.table_name AND c.column_name = kcu.column_name
        AND c.table_schema = kcu.table_schema
    LEFT JOIN information_schema.table_constraints tc
        ON kcu.constraint_name = tc.constraint_name AND tc.table_schema = kcu.table_schema
    LEFT JOIN information_schema.constraint_column_usage ccu
        ON tc.constraint_name = ccu.constraint_name AND tc.table_schema = ccu.table_schema
        AND tc.constraint_type = 'FOREIGN KEY'
    WHERE t.table_schema = 'public'
        AND t.table_type = 'BASE TABLE'
        AND t.table_name != 'query_history'
    ORDER BY t.table_name, c.ordinal_position;
    """
    async with async_session() as session:
        result = await session.execute(text(query))
        rows = result.fetchall()

    # Build schema text grouped by table
    tables: dict[str, list[str]] = {}
    for row in rows:
        table = row[0]
        col = row[1]
        dtype = row[2]
        nullable = row[3]
        constraint = row[4]
        fk_table = row[5]
        fk_col = row[6]

        if table not in tables:
            tables[table] = []

        col_desc = f"  {col} ({dtype})"
        if constraint == "PRIMARY KEY":
            col_desc += " PRIMARY KEY"
        if constraint == "FOREIGN KEY" and fk_table and fk_col:
            col_desc += f" -> {fk_table}.{fk_col}"
        if nullable == "NO":
            col_desc += " NOT NULL"

        if col_desc not in tables[table]:
            tables[table] = [d for d in tables[table] if not d.startswith(f"  {col} (")]
            tables[table].append(col_desc)

    schema_text = "PostgreSQL Database Schema:\n\n"
    for table, columns in tables.items():
        schema_text += f"Table: {table}\n"
        schema_text += "\n".join(columns) + "\n\n"

    return schema_text


async def get_schema_tables() -> list[dict]:
    """Return structured schema info for the frontend schema explorer."""
    query = """
    SELECT
        t.table_name,
        c.column_name,
        c.data_type,
        c.is_nullable,
        c.column_default
    FROM information_schema.tables t
    JOIN information_schema.columns c
        ON t.table_name = c.table_name AND t.table_schema = c.table_schema
    WHERE t.table_schema = 'public'
        AND t.table_type = 'BASE TABLE'
        AND t.table_name != 'query_history'
    ORDER BY t.table_name, c.ordinal_position;
    """
    async with async_session() as session:
        result = await session.execute(text(query))
        rows = result.fetchall()

    tables: dict[str, list[dict]] = {}
    for row in rows:
        table = row[0]
        if table not in tables:
            tables[table] = []
        tables[table].append({
            "column_name": row[1],
            "data_type": row[2],
            "is_nullable": row[3] == "YES",
            "default": row[4],
        })

    return [{"table_name": name, "columns": cols} for name, cols in tables.items()]

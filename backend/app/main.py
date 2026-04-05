from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware

from app.routers import query, history, schema

app = FastAPI(
    title="AskDB",
    description="Ask your PostgreSQL database questions in natural language",
    version="1.0.0",
)

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

app.include_router(query.router, prefix="/api", tags=["Query"])
app.include_router(history.router, prefix="/api", tags=["History"])
app.include_router(schema.router, prefix="/api", tags=["Schema"])


@app.get("/api/health")
async def health_check():
    return {"status": "ok"}

"""Main API Router - aggregates all endpoint routers."""

from fastapi import APIRouter

api_router = APIRouter()


@api_router.get("/", tags=["Root"])
async def root() -> dict:
    """API root endpoint."""
    return {
        "message": "AIOS API v1",
        "docs": "/api/docs",
    }


# Future route inclusions:
# api_router.include_router(auth_router, prefix="/auth", tags=["Authentication"])
# api_router.include_router(documents_router, prefix="/documents", tags=["Documents"])
# api_router.include_router(todos_router, prefix="/todos", tags=["Todos"])
# api_router.include_router(fitness_router, prefix="/fitness", tags=["Fitness"])
# api_router.include_router(coding_router, prefix="/coding", tags=["Coding"])
# api_router.include_router(learning_router, prefix="/learning", tags=["Learning"])
# api_router.include_router(planner_router, prefix="/planner", tags=["Planner"])
# api_router.include_router(research_router, prefix="/research", tags=["Research"])
# api_router.include_router(agents_router, prefix="/agents", tags=["AI Agents"])

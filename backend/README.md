# Backend - FastAPI

## Purpose
RESTful API server powering the AIOS application.

## Responsibilities
- HTTP API endpoints for all application features
- Authentication and authorization
- Database management and migrations
- Background task processing via Celery
- WebSocket connections for real-time features
- Integration with AI services

## Tech Stack
- **Framework**: FastAPI 0.111+
- **ORM**: SQLAlchemy 2.0 (async)
- **Database**: PostgreSQL 16
- **Cache**: Redis 7
- **Task Queue**: Celery 5.4
- **Auth**: JWT (python-jose)

## Running

```bash
cd backend
pip install -r requirements.txt
uvicorn app.main:app --reload --port 8000
```

## Structure
```
backend/
├── app/
│   ├── api/          # Route handlers and controllers
│   ├── config/       # Application settings
│   ├── core/         # Framework utilities
│   ├── database/     # DB session and migrations
│   ├── middleware/   # Request/response pipeline
│   ├── models/       # SQLAlchemy ORM models
│   ├── repositories/ # Data access layer
│   ├── schemas/      # Pydantic validation schemas
│   ├── security/     # Auth and encryption
│   ├── services/     # Business logic
│   └── utils/        # Shared utilities
├── requirements.txt
└── Dockerfile
```

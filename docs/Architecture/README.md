# Architecture

## System Overview

AIOS follows a modular microservices architecture with a multi-agent AI core.

```
┌──────────────────────────────────────────────────────────────┐
│                        FRONTEND                               │
│              React 19 + TypeScript + Vite                      │
│         Redux Toolkit | MUI | TailwindCSS                     │
└──────────────────────┬───────────────────────────────────────┘
                       │ REST / WebSocket
┌──────────────────────▼───────────────────────────────────────┐
│                     BACKEND API                                │
│              FastAPI + SQLAlchemy + PostgreSQL                 │
│         JWT Auth | Redis Cache | Celery Workers               │
└──────────────────────┬───────────────────────────────────────┘
                       │ Internal API / gRPC
┌──────────────────────▼───────────────────────────────────────┐
│                    AI SERVICES                                 │
│          LangGraph Supervisor + Specialized Agents             │
│       RAG Pipeline | Memory | Tools | MCP Protocol            │
└──────────────────────┬───────────────────────────────────────┘
                       │
┌──────────────────────▼───────────────────────────────────────┐
│                   DATA LAYER                                   │
│    PostgreSQL | Qdrant (Vector) | Redis (Cache/Queue)         │
└──────────────────────────────────────────────────────────────┘
```

## Design Principles

1. **Clean Architecture** - Dependency inversion, layers don't depend on outer layers
2. **SOLID Principles** - Single responsibility, open/closed, interface segregation
3. **Domain-Driven Design** - Business logic at the center
4. **Repository Pattern** - Abstract data access from business logic
5. **Event-Driven** - Loose coupling via events and message queues

## Agent Architecture

```
┌─────────────────────────────────────────────────┐
│              SUPERVISOR AGENT                     │
│         (Intent Classification + Routing)         │
└───┬────┬────┬────┬────┬────┬────┬────┬─────────┘
    │    │    │    │    │    │    │    │
    ▼    ▼    ▼    ▼    ▼    ▼    ▼    ▼
┌────┐┌────┐┌────┐┌────┐┌────┐┌────┐┌────┐┌────┐
│Doc ││Todo││Fit ││Code││Learn││Plan││Res ││Mem │
│    ││    ││    ││    ││     ││    ││    ││    │
└────┘└────┘└────┘└────┘└─────┘└────┘└────┘└────┘
```

## Data Flow

1. User sends request via Frontend
2. Backend validates, authenticates, and routes
3. AI Services receives task via internal API
4. Supervisor Agent classifies intent and routes to specialist
5. Specialist agent executes using tools, RAG, and memory
6. Response streams back to user via WebSocket

## Security Architecture

- JWT-based authentication with refresh tokens
- Role-based access control (RBAC)
- API rate limiting per user/endpoint
- Input validation at every boundary
- Encrypted secrets management

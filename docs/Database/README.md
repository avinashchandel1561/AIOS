# Database Schema

## Overview

AIOS uses PostgreSQL as the primary relational database and Qdrant for vector storage.

## Entity Relationship Diagram

```
┌──────────────┐     ┌──────────────────┐     ┌─────────────────┐
│    users     │     │   conversations  │     │    messages     │
├──────────────┤     ├──────────────────┤     ├─────────────────┤
│ id (PK)      │◄────│ user_id (FK)     │◄────│ conversation_id │
│ email        │     │ id (PK)          │     │ id (PK)         │
│ password_hash│     │ title            │     │ role            │
│ full_name    │     │ agent_type       │     │ content         │
│ created_at   │     │ created_at       │     │ metadata        │
│ updated_at   │     │ updated_at       │     │ created_at      │
└──────────────┘     └──────────────────┘     └─────────────────┘
        │
        │           ┌──────────────────┐     ┌─────────────────┐
        │           │    documents     │     │     todos       │
        └──────────►├──────────────────┤     ├─────────────────┤
                    │ id (PK)          │     │ id (PK)         │
                    │ user_id (FK)     │     │ user_id (FK)    │
                    │ title            │     │ title           │
                    │ content          │     │ description     │
                    │ file_path        │     │ priority        │
                    │ doc_type         │     │ status          │
                    │ metadata         │     │ due_date        │
                    │ created_at       │     │ created_at      │
                    └──────────────────┘     └─────────────────┘

┌──────────────────┐     ┌──────────────────┐
│  fitness_logs    │     │  study_plans     │
├──────────────────┤     ├──────────────────┤
│ id (PK)          │     │ id (PK)          │
│ user_id (FK)     │     │ user_id (FK)     │
│ workout_type     │     │ topic            │
│ duration         │     │ modules          │
│ calories         │     │ progress         │
│ notes            │     │ created_at       │
│ date             │     │ updated_at       │
└──────────────────┘     └──────────────────┘
```

## Vector Store (Qdrant)

Collections:
- `aios_documents` - Document embeddings for RAG
- `aios_memory` - Long-term memory embeddings
- `aios_conversations` - Conversation context embeddings

## Migrations

Using Alembic for database migrations:
```bash
cd backend
alembic init alembic
alembic revision --autogenerate -m "description"
alembic upgrade head
```

# AIOS - AI Multi-Agent Personal Assistant

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Python](https://img.shields.io/badge/Python-3.11+-blue.svg)](https://python.org)
[![React](https://img.shields.io/badge/React-19-61DAFB.svg)](https://react.dev)
[![FastAPI](https://img.shields.io/badge/FastAPI-0.111+-green.svg)](https://fastapi.tiangolo.com)

## Overview

AIOS is a production-grade AI Multi-Agent Personal Assistant that orchestrates specialized AI agents to help users manage documents, tasks, fitness, coding, learning, planning, and research — all from a unified interface.

## Architecture

- **Frontend**: React 19 + TypeScript + Vite + Redux Toolkit + MUI + TailwindCSS
- **Backend**: FastAPI + SQLAlchemy + PostgreSQL + Redis + Celery
- **AI Services**: LangChain/LangGraph + RAG Pipeline + MCP Protocol + Multi-Agent Supervisor
- **Infrastructure**: Docker + Kubernetes + Terraform + Prometheus + Grafana

## Quick Start

```bash
# Clone
git clone https://github.com/avinashchandel1561/AIOS.git
cd AIOS

# Setup
chmod +x scripts/setup.sh
./scripts/setup.sh

# Development
./scripts/dev.sh

# Docker
docker-compose up --build
```

## Project Structure

```
AIOS/
├── frontend/          # React 19 SPA
├── backend/           # FastAPI REST API
├── ai-services/       # Multi-Agent AI System
├── shared/            # Shared models, DTOs, constants
├── infrastructure/    # Docker, K8s, Terraform, Monitoring
├── docs/              # Architecture & API documentation
├── scripts/           # Automation scripts
├── tests/             # Unit, integration, e2e tests
└── .github/           # CI/CD workflows
```

## Features

| Agent | Capability |
|-------|-----------|
| Document Agent | Summarization, Q&A, extraction, RAG |
| Todo Agent | Task management, prioritization, scheduling |
| Fitness Agent | Workout planning, nutrition, progress tracking |
| Coding Agent | Code review, generation, debugging |
| Learning Agent | Study plans, flashcards, knowledge graphs |
| Planner Agent | Calendar, goals, habit tracking |
| Research Agent | Web research, paper analysis, citations |
| Memory Agent | Long-term memory, context retrieval |
| Supervisor Agent | Orchestration, routing, conflict resolution |

## Development

```bash
# Backend
cd backend && pip install -r requirements.txt && uvicorn app.main:app --reload

# Frontend
cd frontend && npm install && npm run dev
```

## Documentation

- [Architecture](docs/Architecture/README.md)
- [API Reference](docs/API/README.md)
- [Database Schema](docs/Database/README.md)
- [Deployment Guide](docs/Deployment/README.md)
- [AI System Design](docs/AI/README.md)
- [Roadmap](docs/Roadmap/README.md)

## License

MIT License - see [LICENSE](LICENSE) for details.

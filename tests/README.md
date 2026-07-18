# Tests

## Purpose
Comprehensive test suite for all AIOS services.

## Responsibilities
- Backend unit and integration tests
- Frontend component and hook tests
- Cross-service integration tests
- End-to-end browser automation tests

## Structure
```
tests/
├── backend/      # FastAPI backend tests
├── frontend/     # React frontend tests
├── integration/  # Cross-service tests
└── e2e/          # End-to-end browser tests
```

## Running

```bash
# Backend tests
cd backend && pytest

# Frontend tests
cd frontend && npm test

# E2E tests
npx playwright test
```

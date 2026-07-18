# API Reference

## Base URL

```
Development: http://localhost:8000/api/v1
Production:  https://api.aios.app/api/v1
```

## Authentication

All authenticated endpoints require a Bearer token in the Authorization header.

```
Authorization: Bearer <access_token>
```

## Endpoints

### Auth
| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/auth/register` | Register new user |
| POST | `/auth/login` | Login and get tokens |
| POST | `/auth/refresh` | Refresh access token |
| POST | `/auth/logout` | Invalidate tokens |

### Documents
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/documents` | List user documents |
| POST | `/documents` | Upload document |
| GET | `/documents/:id` | Get document details |
| DELETE | `/documents/:id` | Delete document |
| POST | `/documents/:id/ask` | Q&A over document |

### Todos
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/todos` | List todos |
| POST | `/todos` | Create todo |
| PATCH | `/todos/:id` | Update todo |
| DELETE | `/todos/:id` | Delete todo |

### AI Agents
| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/agents/chat` | Send message to agent |
| GET | `/agents/conversations` | List conversations |
| GET | `/agents/conversations/:id` | Get conversation |
| DELETE | `/agents/conversations/:id` | Delete conversation |

### Fitness
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/fitness/logs` | Get fitness logs |
| POST | `/fitness/logs` | Log workout |
| GET | `/fitness/plan` | Get AI workout plan |

## WebSocket

```
ws://localhost:8000/ws/chat?token=<access_token>
```

Real-time streaming for AI agent responses.

## Error Response Format

```json
{
  "error": {
    "code": "VALIDATION_ERROR",
    "message": "Human-readable error message",
    "details": {}
  }
}
```

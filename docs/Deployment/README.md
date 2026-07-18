# Deployment Guide

## Environments

| Environment | Purpose | URL |
|-------------|---------|-----|
| Development | Local development | localhost:3000 / localhost:8000 |
| Staging | Pre-production testing | staging.aios.app |
| Production | Live application | aios.app |

## Docker Deployment

```bash
# Build and start
docker-compose up --build -d

# Scale services
docker-compose up --scale celery-worker=3 -d

# View logs
docker-compose logs -f backend
```

## Kubernetes Deployment

```bash
# Apply manifests
kubectl apply -f infrastructure/kubernetes/

# Check status
kubectl get pods -n aios

# Scale
kubectl scale deployment aios-backend --replicas=3 -n aios
```

## CI/CD Pipeline

```
Push to main → GitHub Actions → Build → Test → Docker Build → Deploy
```

### Pipeline Stages
1. **Lint & Type Check** - Code quality verification
2. **Unit Tests** - Backend + Frontend tests
3. **Build** - Docker image construction
4. **Integration Tests** - Cross-service tests
5. **Deploy** - Rolling deployment to target environment

## Environment Variables

Required for production:
- `APP_SECRET_KEY` - Application secret
- `JWT_SECRET_KEY` - JWT signing key
- `DATABASE_URL` - PostgreSQL connection
- `REDIS_URL` - Redis connection
- `OPENAI_API_KEY` - AI model access

## Health Checks

- Backend: `GET /health`
- AI Services: `GET /health`
- Frontend: HTTP 200 on root

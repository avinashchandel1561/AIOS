#!/bin/bash
set -e

echo "▶️  AIOS Run Script"
echo "=================="

MODE="${1:-dev}"

case "$MODE" in
    dev)
        echo "Running in development mode..."
        ./scripts/dev.sh
        ;;
    docker)
        echo "Running with Docker..."
        ./scripts/docker.sh up
        ;;
    prod)
        echo "Running in production mode..."
        docker-compose -f docker-compose.yml -f docker-compose.prod.yml up -d
        ;;
    *)
        echo "Usage: ./scripts/run.sh [dev|docker|prod]"
        exit 1
        ;;
esac

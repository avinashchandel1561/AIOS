#!/bin/bash
set -e

echo "🐳 AIOS Docker Management"
echo "========================="

case "${1:-up}" in
    up)
        echo "Starting all services..."
        docker-compose up --build -d
        echo "✅ Services started. Access at http://localhost:3000"
        ;;
    down)
        echo "Stopping all services..."
        docker-compose down
        echo "✅ Services stopped."
        ;;
    logs)
        docker-compose logs -f "${2:-}"
        ;;
    rebuild)
        echo "Rebuilding and restarting..."
        docker-compose down
        docker-compose up --build -d
        echo "✅ Rebuilt and restarted."
        ;;
    clean)
        echo "Cleaning all containers and volumes..."
        docker-compose down -v --remove-orphans
        echo "✅ Cleaned."
        ;;
    *)
        echo "Usage: ./scripts/docker.sh [up|down|logs|rebuild|clean]"
        exit 1
        ;;
esac

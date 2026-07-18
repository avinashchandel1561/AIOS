#!/bin/bash
set -e

echo "🚀 AIOS Setup Script"
echo "===================="

# Check prerequisites
command -v python3 >/dev/null 2>&1 || { echo "❌ Python 3.11+ is required"; exit 1; }
command -v node >/dev/null 2>&1 || { echo "❌ Node.js 20+ is required"; exit 1; }
command -v docker >/dev/null 2>&1 || { echo "⚠️  Docker not found (optional for development)"; }

# Setup environment
if [ ! -f .env ]; then
    echo "📝 Creating .env from .env.example..."
    cp .env.example .env
fi

# Backend setup
echo ""
echo "🐍 Setting up Backend..."
cd backend
python3 -m venv venv
source venv/bin/activate
pip install --upgrade pip
pip install -r requirements.txt
cd ..

# Frontend setup
echo ""
echo "⚛️  Setting up Frontend..."
cd frontend
npm install
cd ..

echo ""
echo "✅ Setup complete!"
echo ""
echo "Next steps:"
echo "  1. Update .env with your API keys"
echo "  2. Start services: ./scripts/dev.sh"
echo "  3. Or use Docker: docker-compose up"

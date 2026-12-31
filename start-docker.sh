#!/bin/bash

# Fractaleyez Docker Startup Script
# Starts MongoDB, builds the app, and serves it on port 3102

set -e

echo "🎨 Fractaleyez - Docker Startup"
echo "================================"
echo ""

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Check if Docker is running
if ! docker info > /dev/null 2>&1; then
    echo -e "${RED}❌ Docker is not running. Please start Docker first.${NC}"
    exit 1
fi

echo -e "${YELLOW}📦 Step 1: Starting MongoDB container...${NC}"
docker-compose up -d mongodb

# Wait for MongoDB to be ready
echo "Waiting for MongoDB to be ready..."
sleep 5

# Check MongoDB is healthy
for i in {1..30}; do
    if docker exec fractaleyez-mongodb-1 mongosh --eval "db.adminCommand('ping')" > /dev/null 2>&1; then
        echo -e "${GREEN}✅ MongoDB is ready${NC}"
        break
    fi
    if [ $i -eq 30 ]; then
        echo -e "${RED}❌ MongoDB failed to start${NC}"
        exit 1
    fi
    sleep 1
done

echo ""
echo -e "${YELLOW}📦 Step 2: Installing dependencies...${NC}"
pnpm install

echo ""
echo -e "${YELLOW}🏗️  Step 3: Building the application...${NC}"
pnpm build

echo ""
echo -e "${YELLOW}🚀 Step 4: Starting servers...${NC}"

# Start backend server in background
echo "Starting backend server on port 8080..."
pnpm server-dev > /tmp/fractaleyez-server.log 2>&1 &
SERVER_PID=$!

# Wait for backend to be ready
echo "Waiting for backend to start..."
sleep 5

for i in {1..30}; do
    if curl -s http://localhost:8080/api/ping > /dev/null 2>&1; then
        echo -e "${GREEN}✅ Backend server is ready${NC}"
        break
    fi
    if [ $i -eq 30 ]; then
        echo -e "${RED}❌ Backend failed to start. Check /tmp/fractaleyez-server.log${NC}"
        kill $SERVER_PID 2>/dev/null || true
        exit 1
    fi
    sleep 1
done

# Cleanup function
cleanup() {
    echo ""
    echo "Stopping servers..."
    kill $SERVER_PID 2>/dev/null || true
    exit 0
}

# Set trap to cleanup on script exit
trap cleanup INT TERM

echo ""
echo -e "${GREEN}================================${NC}"
echo -e "${GREEN}🎨 Fractaleyez is ready!${NC}"
echo -e "${GREEN}================================${NC}"
echo ""
echo "📍 Frontend: http://localhost:3102"
echo "📍 Backend:  http://localhost:8080"
echo "📍 MongoDB:  localhost:27017"
echo ""
echo "Press Ctrl+C to stop all servers"
echo ""

# Start frontend on port 3102
cd /home/dude/Projects/Fractaleyez
npx webpack serve --mode development --port 3102 --static public/
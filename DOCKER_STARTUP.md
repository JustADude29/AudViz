# Fractaleyez - Docker Startup

## Quick Start

Run the startup script to launch everything automatically:

```bash
./start-docker.sh
```

This will:
1. ✅ Start MongoDB in Docker
2. ✅ Install dependencies
3. ✅ Build the application
4. ✅ Start the backend server (port 8080)
5. ✅ Start the frontend server (port 3102)

## Access Points

- **Frontend**: http://localhost:3102
- **Backend API**: http://localhost:8080
- **MongoDB**: localhost:27017

## Stopping

Press `Ctrl+C` to stop all servers gracefully.

To stop MongoDB:
```bash
docker-compose down
```

## Manual Start (Alternative)

If you prefer to start services manually:

```bash
# Start MongoDB
docker-compose up -d mongodb

# Install dependencies
pnpm install

# Build
pnpm build

# Start backend (in one terminal)
pnpm server-dev

# Start frontend on port 3102 (in another terminal)
npx webpack serve --mode development --port 3102 --static public/
```

## Troubleshooting

### Port 3102 already in use
If port 3102 is busy, change the port in `start-docker.sh`:
```bash
npx webpack serve --mode development --port YOUR_PORT --static public/
```

### MongoDB won't start
```bash
docker-compose down
docker-compose up -d mongodb
docker logs fractaleyez-mongodb-1
```

### Backend won't start
Check the logs:
```bash
cat /tmp/fractaleyez-server.log
```

### Frontend build fails
```bash
rm -rf node_modules public/*.js*
pnpm install
pnpm build
```

## What's Running

- **MongoDB**: Database for presets and user data
- **Backend** (:8080): Express API server
- **Frontend** (:3102): Webpack dev server with hot reload

## Notes

- The app runs without authentication (Clerk removed)
- All visual features work
- Press **G** to toggle the logo/eye shape
- Press **N** for sidebar menu
- Press **M** for expanded config
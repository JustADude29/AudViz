# Fractaleyez Local Setup Complete

## Services Running

### Backend API Server
- **Port**: 8080
- **Status**: ✅ Running
- **MongoDB**: Connected
- **Log**: Check with `cat /tmp/server.log`
- **Process**: Background process started with `pnpm server-dev`

### Frontend Dev Server
- **Port**: 3000
- **Status**: ✅ Running
- **Proxy**: `/api` requests proxied to http://localhost:8080
- **Log**: Check with `cat /tmp/client.log`
- **Process**: Background process started with `pnpm client-dev`

### MongoDB
- **Port**: 27017
- **Status**: ✅ Running in Docker
- **Container**: `fractaleyez-mongodb-1`
- **Database**: `fractaleyez-dev`

## Access Points

- **Main App**: http://localhost:3000
- **API Health Check**: http://localhost:8080/api/ping
- **API Endpoint**: http://localhost:8080/api/*

## Environment Configuration

The `.env` file has been created with placeholder values for development:
- MongoDB connection to localhost:27017
- Placeholder Clerk keys (replace with real keys for authentication)
- Placeholder R2 storage keys (for file uploads)
- Stripe billing disabled by default (uncomment in `.env` if needed)

## Next Steps

### For Full Functionality

1. **Set up Clerk Authentication**:
   - Sign up at https://clerk.com
   - Get your development keys
   - Replace `CLERK_SECRET_KEY` and `CLERK_PUBLISHABLE_KEY` in `.env`

2. **Set up Cloudflare R2** (optional, for file uploads):
   - Sign up at https://www.cloudflare.com/products/r2/
   - Create a bucket and get credentials
   - Update R2_* variables in `.env`

3. **Set up Stripe** (optional, for billing):
   - Follow instructions in `docs/stripe-setup.md`
   - Uncomment and set STRIPE_* variables in `.env`

4. **Seed the database** (optional):
   ```bash
   pnpm seed
   pnpm seed-packs
   ```

## Useful Commands

```bash
# Stop servers
pkill -f "client-dev" || true
pkill -f "server-dev" || true

# Stop MongoDB
docker-compose down

# Restart everything
docker-compose up -d
pnpm server-dev &
pnpm client-dev &

# Run tests
pnpm test

# Type check
pnpm typecheck

# Lint
pnpm lint

# Build for production
pnpm build
```

## Troubleshooting

- **MongoDB connection failed**: Check if Docker container is running with `docker ps | grep mongo`
- **Port 8080 in use**: Server will fail to start. Kill existing process with `pkill -f server-dev`
- **Port 3000 in use**: Webpack will try ports 3000-3019 automatically
- **Missing Clerk keys**: App will load but authentication won't work until you add real keys

## Project Structure

- `src/` - Frontend React/TypeScript code
- `server/` - Backend Express API
- `packages/` - Workspace packages (beatsense, sprite-strip)
- `public/` - Static assets and build output
- `scripts/` - Utility scripts
- `docs/` - Documentation

## Notes

- The client dev server uses webpack with hot reload
- The server dev server uses tsx with file watching
- Both processes need to run for the app to work
- The app requires microphone access to work fully
- Visual rendering happens independently of the React UI in `src/main.ts`
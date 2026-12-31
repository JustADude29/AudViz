# Repository Updated ✅

## What Was Done

1. ✅ Removed old GitHub remote
2. ✅ Added new Gitea remote: https://gitea.dudebox.online/justAdude/AudViz.git
3. ✅ Committed all changes (Clerk removal + Docker setup)
4. ✅ Force pushed to the new repository

## Repository

**New URL**: https://gitea.dudebox.online/justAdude/AudViz.git

## Changes Pushed

- Removed Clerk authentication (app runs in guest mode)
- Added Docker startup script (`start-docker.sh`)
- Added MongoDB Docker Compose setup
- Added setup documentation
- Frontend serves on port 3102

## Clone the Repository

```bash
git clone https://gitea.dudebox.online/justAdude/AudViz.git
cd AudViz
./start-docker.sh
```

Then open: http://localhost:3102

## Quick Commands

```bash
# Start everything
./start-docker.sh

# Stop everything
docker-compose down
pkill -f webpack
pkill -f "node.*server"
```

---

**Repository successfully updated and pushed!** 🎉
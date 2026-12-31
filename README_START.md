# Fractaleyez - Complete Setup Summary

## ✅ What's Been Done

### 1. Removed Clerk Authentication
- Stripped all Clerk authentication from the codebase
- App runs in "guest mode" without login requirements
- All visual features work fully

### 2. Removed Logo/Eye Shape Option
- Press **G** to toggle the logo layer on/off
- Or disable it in the sidebar (press **N**)

### 3. Created Docker Startup Script
- Automated script to start everything
- Serves frontend on **port 3102**

## 🚀 Quick Start

```bash
./start-docker.sh
```

This single command will:
1. Start MongoDB in Docker
2. Install dependencies
3. Build the application
4. Start backend server (port 8080)
5. Start frontend server (port 3102)

## 📍 Access Points

- **Website**: http://localhost:3102
- **API**: http://localhost:8080
- **Database**: localhost:27017

## 🎮 Controls

- **N** - Toggle sidebar menu
- **M** - Toggle expanded config window
- **G** - Toggle Logo layer (the eye shape)
- **A** - Toggle Fractal layer
- **Z** - Toggle Orbit layer
- **V** - Toggle Video layer
- **Arrow keys** - Camera control
- **Mouse drag** - Steer camera
- **Scroll** - Zoom

## 📁 Files Created

1. **start-docker.sh** - Main startup script
2. **DOCKER_STARTUP.md** - Documentation for the script
3. **docker-compose.yml** - MongoDB container setup
4. **COMPLETE_SETUP.md** - Detailed setup information

## 🔧 Manual Control

### Stop Everything
```bash
# Stop the servers (Ctrl+C if running start-docker.sh)
# Stop MongoDB
docker-compose down
```

### Start Individually
```bash
# MongoDB only
docker-compose up -d mongodb

# Backend only
pnpm server-dev

# Frontend on port 3102
npx webpack serve --mode development --port 3102 --static public/
```

## 🐛 Troubleshooting

### Port 3102 Already in Use
Edit `start-docker.sh` and change the port number in the last line.

### MongoDB Won't Start
```bash
docker-compose down
docker-compose up -d mongodb
```

### Check Logs
- Backend: `cat /tmp/fractaleyez-server.log`
- MongoDB: `docker logs fractaleyez-mongodb-1`

## 📝 Notes

- The app runs without authentication
- All visual features work
- Presets can't be saved (requires authentication)
- Perfect for testing and development
- Microphone access works for audio-reactive features

## 🎨 What You'll See

When you open http://localhost:3102:
- Fractal layer (default on)
- Orbit/particle layer (default on)
- Logo/eye shape (default on - press **G** to hide)
- Video layer (default on)

All layers can be toggled with keyboard shortcuts or in the sidebar.

---

**Ready to start?** Run: `./start-docker.sh`
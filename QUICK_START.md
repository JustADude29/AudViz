# Fractaleyez - Quick Start

## ✅ Status: Running

All services are up:
- MongoDB: Docker on port 27017
- Backend: http://localhost:8080  
- Frontend: http://localhost:3000

## 🎯 Try It Now

**Open your browser to:** http://localhost:3000

The app should now work without the Clerk error. You should see:
- The fractal/particle visualizer running
- No errors in the console (just a warning about missing Clerk keys)
- Working keyboard controls

## ⌨️ Controls

- **N** - Open/close sidebar menu
- **M** - Open/close expanded config window  
- **A** - Toggle Fractal layer
- **Z** - Toggle Orbit layer
- **G** - Toggle Logo layer
- **V** - Toggle Video layer
- **Arrow keys** - Control camera speed/rotation
- **Mouse drag** - Steer camera
- **Scroll** - Zoom

## 🎤 Microphone

Grant microphone access when prompted for audio-reactive features. The visuals will respond to music/sound playing around you.

## 📝 Notes

- Running without authentication (Clerk keys are placeholders)
- Core visualizer works fully
- Saving presets requires real Clerk keys (see FIX_APPLIED.md)
- All keyboard shortcuts should work now

## 🔄 If Issues Persist

**Hard refresh the browser:**
- Chrome/Edge: Ctrl+Shift+R (Windows/Linux) or Cmd+Shift+R (Mac)
- Firefox: Ctrl+F5 (Windows/Linux) or Cmd+Shift+R (Mac)

**Check the console** (F12) - you should see:
- ⚠️ Warning: "CLERK_PUBLISHABLE_KEY is not set or invalid..."
- ❌ NOT the Clerk error about invalid publishable key

**Restart if needed:**
```bash
pkill -f webpack
cd /home/dude/Projects/Fractaleyez && pnpm client-dev &
```

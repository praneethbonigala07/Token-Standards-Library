@echo off
title TokenStandardLibrary - Ultra Fast Launch
cls
color 0A
echo ⚡ ULTRA FAST FRONTEND LAUNCHER ⚡
echo ==========================================
echo.

:: Kill all Node processes immediately
echo 🔥 Terminating all Node processes...
taskkill /f /im node.exe /t > nul 2>&1
taskkill /f /im npm.cmd > nul 2>&1

:: Clear npm cache
echo 🧹 Clearing npm cache...
cd "c:\Users\Sajida\Desktop\New Project\frontend"
npm cache clean --force > nul 2>&1

:: Set Node.js optimization flags
set NODE_OPTIONS=--max-old-space-size=4096
set FAST_REFRESH=false
set GENERATE_SOURCEMAP=false

echo 🚀 Starting optimized React server...
echo.
echo ✅ Server will be available at: http://localhost:3000
echo ✅ This process is optimized for speed
echo.

:: Start browser immediately (don't wait for server)
timeout /t 2 > nul
start "" "http://localhost:3000"

:: Start server with optimizations
npm start --silent

echo.
echo 🎉 Server started successfully!
pause

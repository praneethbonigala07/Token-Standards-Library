@echo off
title TokenStandardLibrary - Quick Start
cls
color 0A

echo ================================================
echo 🚀 STARTING TOKENSTANDARDLIBRARY FRONTEND
echo ================================================
echo.

:: Navigate to frontend directory
cd /d "c:\Users\Sajida\Desktop\New Project\frontend"

:: Check if npm is available
echo 🔍 Checking Node.js installation...
npm --version >nul 2>&1
if errorlevel 1 (
    echo ❌ npm not found! Please install Node.js first.
    pause
    exit /b 1
)

echo ✅ Node.js found!
echo.

:: Kill any existing Node processes
echo 🧹 Cleaning up existing processes...
taskkill /f /im node.exe >nul 2>&1
timeout /t 2 >nul

:: Start the React development server
echo 🚀 Starting React development server...
echo.
echo 📍 Frontend will be available at: http://localhost:3000
echo 📍 Press Ctrl+C to stop the server
echo 📍 Keep this window open!
echo.

:: Start browser in background first
start "" /min cmd /c "timeout /t 8 >nul && start http://localhost:3000"

:: Start npm server in foreground (this keeps the window open)
npm start

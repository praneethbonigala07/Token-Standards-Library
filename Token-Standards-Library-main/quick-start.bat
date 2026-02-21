@echo off
cls
echo 🚀 Quick Frontend Launcher
echo ==========================================
echo.

echo Killing any existing Node processes...
taskkill /f /im node.exe > nul 2>&1

echo Waiting 3 seconds...
timeout /t 3 > nul

echo Navigating to frontend directory...
cd "c:\Users\Sajida\Desktop\New Project\frontend"

echo Starting React server...
echo.
echo Browser will open automatically at http://localhost:3000
echo Press Ctrl+C to stop the server
echo.

start "" "http://localhost:3000"
npm start

pause

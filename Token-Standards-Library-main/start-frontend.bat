@echo off
cls
echo.
echo ==========================================
echo 🎨 TokenStandardLibrary Frontend Launcher
echo ==========================================
echo.

echo 📂 Navigating to frontend directory...
cd frontend

if not exist "package.json" (
    echo ❌ Error: Frontend directory not found or incomplete
    echo Please ensure the frontend folder exists with package.json
    pause
    exit /b 1
)

echo ✅ Found frontend directory
echo.

echo 📦 Installing dependencies (this may take a moment)...
call npm install --legacy-peer-deps

echo.
echo 🚀 Starting your beautiful TokenStandardLibrary UI...
echo.
echo 🌐 Opening browser at: http://localhost:3000
echo.
echo 💡 Quick Start Tips:
echo    • Make sure you have Petra Wallet installed
echo    • Connect your wallet first
echo    • Use contract address: 0x42 for development
echo    • Initialize your token if you're the admin
echo.

timeout /t 3 /nobreak > nul
start "" "http://localhost:3000"
call npm start

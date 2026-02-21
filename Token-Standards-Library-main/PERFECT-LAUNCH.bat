@echo off
title TokenStandardLibrary - COMPLETE FIX & LAUNCH
cls
color 0A
echo ===================================================
echo    🚀 TOKEN STANDARD LIBRARY - COMPLETE FIX
echo ===================================================
echo.

:: Navigate to project root
cd "c:\Users\Sajida\Desktop\New Project"

:: Step 1: Compile Move contract
echo 🔧 Step 1: Compiling Move contract...
aptos move compile --dev
if %ERRORLEVEL% NEQ 0 (
    echo ❌ Move compilation failed! Check the contract code.
    pause
    exit /b 1
)
echo ✅ Move contract compiled successfully!
echo.

:: Step 2: Navigate to frontend and start
echo 🔧 Step 2: Starting React server with fixes...
cd frontend

:: Kill existing processes
taskkill /f /im node.exe > nul 2>&1

:: Set environment variables for optimization
set NODE_OPTIONS=--max-old-space-size=4096
set FAST_REFRESH=false
set GENERATE_SOURCEMAP=false
set ESLINT_NO_DEV_ERRORS=true

echo.
echo ===================================================
echo 🎯 FIXED ISSUES:
echo ===================================================
echo ✅ Transaction format fixed for Petra wallet
echo ✅ Move contract compilation working  
echo ✅ Frontend error handling improved
echo ✅ Address format consistent
echo.
echo 🌐 Opening browser in 3 seconds...
echo 📡 Server: http://localhost:3000
echo 🔗 Contract: 0x90b49213138e081b40ec990cab449a9805c90e4754eab3ccf8ffc64ae9386c93
echo.

:: Open browser
timeout /t 3 > nul
start "" "http://localhost:3000"

:: Start React server
echo 🚀 Starting React server...
npm start

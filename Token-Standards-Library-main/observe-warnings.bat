@echo off
cls
echo.
echo ============================================
echo 🔍 DIAGNOSTIC: Terminal Warning Observer
echo ============================================
echo.

echo This script will:
echo 1. Show exact compilation output
echo 2. Capture all warnings
echo 3. Display React server warnings
echo 4. Save logs for analysis
echo.
pause

echo.
echo 📝 [DIAGNOSTIC] Move Contract Compilation...
echo ============================================
aptos move compile --dev
echo.
echo Compilation exit code: %errorlevel%
echo.

echo 🧪 [DIAGNOSTIC] Move Tests...
echo ============================================
aptos move test --dev
echo.
echo Test exit code: %errorlevel%
echo.

echo 🎨 [DIAGNOSTIC] React Development Server...
echo ============================================
cd frontend
echo.
echo Current directory: %cd%
echo.
echo Checking package.json scripts:
type package.json | findstr "scripts" -A 10
echo.

echo Starting React server (observe ALL warnings):
echo ============================================
npm start

echo.
echo 📊 [DIAGNOSTIC COMPLETE]
echo Check above output for warnings
pause

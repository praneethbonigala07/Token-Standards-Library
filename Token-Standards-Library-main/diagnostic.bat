@echo off
cls
echo ==========================================
echo 🔍 TokenStandardLibrary Diagnostic Run
echo ==========================================
echo.

echo Current Directory:
cd
echo.

echo 📝 Testing Move compilation...
aptos move compile --dev 2>&1
echo.
echo Move compilation exit code: %errorlevel%
echo.

echo 📁 Checking project structure...
dir /b
echo.

echo 🎨 Checking frontend...
cd frontend
echo Frontend directory contents:
dir /b
echo.

echo 🚀 Starting React server (will show all warnings)...
echo Press Ctrl+C when you see warnings/errors to stop
echo.
npm start

pause

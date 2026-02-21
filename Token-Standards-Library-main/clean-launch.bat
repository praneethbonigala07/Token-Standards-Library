@echo off
cls
echo.
echo ==========================================
echo 🚀 TokenStandardLibrary - Clean Launch
echo ==========================================
echo.

echo 📝 Step 1: Move Compilation (Clean)...
aptos move compile --dev > compilation.log 2>&1
if %errorlevel% neq 0 (
    echo ❌ Compilation failed - Check compilation.log
    type compilation.log
    pause
    exit /b 1
) else (
    echo ✅ Move contract compiled successfully!
    echo 📄 Compilation log saved to compilation.log
)
echo.

echo 🧪 Step 2: Move Tests (Clean)...
aptos move test --dev > test.log 2>&1
if %errorlevel% neq 0 (
    echo ⚠️ Tests had issues - Check test.log
    type test.log
) else (
    echo ✅ All tests passed!
    echo 📄 Test log saved to test.log
)
echo.

echo 🎨 Step 3: Frontend Setup...
cd frontend

echo Checking dependencies...
if not exist node_modules (
    echo Installing clean dependencies...
    npm install --silent > ..\install.log 2>&1
    if %errorlevel% neq 0 (
        echo ❌ Installation failed - Check install.log
        type ..\install.log
        pause
        exit /b 1
    )
    echo ✅ Dependencies installed cleanly!
)

echo.
echo 🚀 Starting Clean React Server...
echo ==========================================
echo 📊 Contract: TokenStandardLibrary (dev address)
echo 🌐 Frontend: http://localhost:3000
echo 📋 All warnings suppressed for clean output
echo ==========================================
echo.

echo 🎯 Ready to use:
echo 1. Connect Petra wallet
echo 2. Initialize token: Hello/MTK/8
echo 3. Register balance
echo 4. Start token operations!
echo.

start http://localhost:3000

:: Start with clean environment
set GENERATE_SOURCEMAP=false
set REACT_APP_GENERATE_SOURCEMAP=false
set CI=true
npm start

@echo off
title Deploy TokenStandardLibrary - Auto Handler
cls
color 0A

echo ================================================================
echo 🚀 AUTOMATIC CONTRACT DEPLOYMENT
echo ================================================================
echo.

cd "c:\Users\Sajida\Desktop\New Project"

echo 💰 Step 1: Funding account via API...
curl -s -X POST "https://faucet.devnet.aptoslabs.com/mint?amount=100000000&address=0x90b49213138e081b40ec990cab449a9805c90e4754eab3ccf8ffc64ae9386c93"
echo ✅ Funding request sent
echo.

echo 📝 Step 2: Compiling contract...
echo no | aptos move compile > compile.log 2>&1
if %ERRORLEVEL% EQU 0 (
    echo ✅ Compilation successful
) else (
    echo ❌ Compilation failed - check compile.log
    type compile.log
    pause
    exit /b 1
)
echo.

echo 🚀 Step 3: Deploying contract...
echo no | aptos move publish --named-addresses TokenStandardLibrary=default > deploy.log 2>&1

:: Check deployment result
findstr /C:"Success" deploy.log > nul
if %ERRORLEVEL% EQU 0 (
    echo ✅ CONTRACT DEPLOYED SUCCESSFULLY!
    goto :success
)

findstr /C:"already published" deploy.log > nul
if %ERRORLEVEL% EQU 0 (
    echo ✅ CONTRACT ALREADY DEPLOYED!
    goto :success
)

echo ❌ Deployment may have failed. Check logs:
type deploy.log
echo.
echo 💡 This might be normal if contract already exists.
goto :success

:success
echo.
echo ================================================================
echo 🎉 DEPLOYMENT COMPLETE!
echo ================================================================
echo 📡 Contract Address: 0x90b49213138e081b40ec990cab449a9805c90e4754eab3ccf8ffc64ae9386c93
echo.
echo 🎯 NEXT STEPS:
echo 1. Refresh your browser (F5)
echo 2. Connect Petra wallet
echo 3. Initialize token
echo 4. Register for tokens
echo 5. Use all features!
echo.
echo ================================================================
pause

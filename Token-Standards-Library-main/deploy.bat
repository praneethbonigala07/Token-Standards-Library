@echo off
title Deploy TokenStandardLibrary Contract
cls
color 0A
echo ========================================
echo 🚀 DEPLOYING TOKEN STANDARD LIBRARY
echo ========================================
echo.

cd "c:\Users\Sajida\Desktop\New Project"

echo 📝 Step 1: Compiling Move contract...
aptos move compile --named-addresses TokenStandardLibrary=default
if %ERRORLEVEL% NEQ 0 (
    echo ❌ Compilation failed!
    pause
    exit /b 1
)
echo ✅ Compilation successful!
echo.

echo 🚀 Step 2: Deploying to Aptos devnet...
aptos move publish --named-addresses TokenStandardLibrary=default --profile default
if %ERRORLEVEL% NEQ 0 (
    echo ❌ Deployment failed!
    echo 💡 Make sure you have:
    echo    - Aptos CLI installed
    echo    - Internet connection
    echo    - Sufficient APT tokens for gas
    pause
    exit /b 1
)

echo.
echo ✅ CONTRACT DEPLOYED SUCCESSFULLY!
echo ========================================
echo 📡 Your contract is now live on Aptos devnet
echo 🎯 Next steps:
echo    1. Refresh your browser
echo    2. Connect your Petra wallet  
echo    3. Initialize your token
echo    4. Register for tokens
echo ========================================
echo.
pause

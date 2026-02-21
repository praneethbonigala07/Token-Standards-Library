@echo off
title Deploy TokenStandardLibrary Contract - SIMPLE
cls
color 0C
echo ================================================================
echo 🚀 DEPLOYING TOKENSTANDARDLIBRARY CONTRACT
echo ================================================================
echo.
echo ⚠️  IMPORTANT: You need to deploy this contract before using the app!
echo.
echo 📋 MANUAL DEPLOYMENT STEPS:
echo.
echo 1️⃣  Open a NEW Command Prompt window
echo 2️⃣  Navigate to your project folder:
echo     cd "c:\Users\Sajida\Desktop\New Project"
echo.
echo 3️⃣  Run this command:
echo     aptos move publish --named-addresses TokenStandardLibrary=default
echo.
echo 4️⃣  When prompted "do you want to overwrite", type: no
echo.
echo 5️⃣  Wait for deployment to complete
echo.
echo 6️⃣  Refresh your browser (F5)
echo.
echo ================================================================
echo ✅ After deployment, you can:
echo    - Initialize your token
echo    - Register for tokens  
echo    - Transfer tokens
echo    - Use all features!
echo ================================================================
echo.
echo 💡 The contract will be deployed to:
echo    0x90b49213138e081b40ec990cab449a9805c90e4754eab3ccf8ffc64ae9386c93
echo.
pause

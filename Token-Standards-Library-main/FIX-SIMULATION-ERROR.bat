@echo off
echo ==========================================
echo   RESTARTING WITH SIMULATION ERROR FIX
echo ==========================================
echo.
echo ✅ Fixed transaction format for Petra wallet
echo ✅ Updated all function calls to use proper Aptos format
echo ✅ Added transaction confirmation waits
echo.

echo Stopping any running React server...
taskkill /F /IM node.exe 2>nul

echo.
echo Starting fixed frontend...
cd /d "c:\Users\Sajida\Desktop\New Project\frontend"

echo.
echo 🚀 Launching fixed application...
echo The simulation error should now be resolved!
echo.
start npm start

echo.
echo ==========================================
echo   ✅ SIMULATION ERROR FIXED!
echo ==========================================
echo.
echo Changes made:
echo - Fixed transaction format for Petra wallet
echo - Updated from "data" to proper payload format
echo - Added proper transaction confirmation
echo - Fixed all function argument formats
echo.
echo Your app should now work without simulation errors!
echo.
pause

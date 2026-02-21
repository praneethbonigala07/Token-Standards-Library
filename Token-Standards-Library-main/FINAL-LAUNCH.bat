@echo off
echo ====================================
echo   COMPLETE TOKEN PROJECT LAUNCHER
echo ====================================
echo.
echo Contract Status: DEPLOYED ✓
echo Address: 0x90b49213138e081b40ec990cab449a9805c90e4754eab3ccf8ffc64ae9386c93
echo.

echo Installing frontend dependencies...
cd /d "c:\Users\Sajida\Desktop\New Project\frontend"
call npm install

echo.
echo Starting the frontend application...
echo The app will open in your browser at http://localhost:3000
echo.
set NODE_OPTIONS=--max-old-space-size=4096
set FAST_REFRESH=false
set GENERATE_SOURCEMAP=false
echo Starting React server with optimizations...
npm start

echo.
echo ================================
echo    PROJECT LAUNCH COMPLETE!
echo ================================

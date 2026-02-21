@echo off
echo ============================================
echo   PROJECT SUBMISSION PACKAGE CREATOR
echo ============================================
echo.

echo Creating project package for submission...
echo.

echo Step 1: Creating project archive...
powershell -Command "Compress-Archive -Path '.' -DestinationPath '../TokenStandardLibrary-Submission.zip' -Force"

echo.
echo Step 2: Package contents:
echo - Smart Contract (Move): sources/TokenStandards.move
echo - Frontend (React): frontend/ folder
echo - Configuration: Move.toml, .aptos/config.yaml  
echo - Documentation: PROJECT-SUBMISSION.md
echo - Launcher: FINAL-LAUNCH.bat
echo.

echo ============================================
echo   📦 SUBMISSION PACKAGE READY!
echo ============================================
echo.
echo Package location: ../TokenStandardLibrary-Submission.zip
echo.
echo This package contains:
echo ✅ Complete working smart contract
echo ✅ Beautiful React frontend  
echo ✅ All configuration files
echo ✅ Documentation and guides
echo ✅ One-click launcher
echo.
echo Ready to submit your Aptos token project! 🚀
echo.
pause

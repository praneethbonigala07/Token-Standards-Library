@echo off
echo =================================
echo   APTOS TOKEN CONTRACT DEPLOYER
echo =================================
echo.
echo This will help you deploy the contract manually.
echo.
echo IMPORTANT: When asked about overwriting config, 
echo type 'no' and press Enter.
echo.
pause
echo.
echo Checking account balance and funding if needed...
call aptos account fund-with-faucet --account 0x90b49213138e081b40ec990cab449a9805c90e4754eab3ccf8ffc64ae9386c93
echo.
echo.
echo Now deploying the contract...
echo When prompted about config, type 'no' and press Enter.
echo.
call aptos move publish --named-addresses TokenStandardLibrary=0x90b49213138e081b40ec990cab449a9805c90e4754eab3ccf8ffc64ae9386c93
echo.
echo.
echo Deployment complete! 
echo You can now run the frontend and initialize your token.
echo.
pause

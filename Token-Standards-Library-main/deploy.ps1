# PowerShell Script to Deploy TokenStandardLibrary Contract
Write-Host "🚀 Deploying TokenStandardLibrary Contract" -ForegroundColor Green
Write-Host "=========================================" -ForegroundColor Cyan

# Set location
Set-Location "c:\Users\Sajida\Desktop\New Project"

# Check if Aptos CLI is available
try {
    $aptosVersion = aptos --version
    Write-Host "✅ Aptos CLI found: $aptosVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ Aptos CLI not found. Please install it first." -ForegroundColor Red
    exit 1
}

# Fund account using REST API
Write-Host "💰 Funding account..." -ForegroundColor Yellow
try {
    $address = "0x90b49213138e081b40ec990cab449a9805c90e4754eab3ccf8ffc64ae9386c93"
    $faucetUrl = "https://faucet.devnet.aptoslabs.com/mint?amount=100000000&address=$address"
    Invoke-RestMethod -Uri $faucetUrl -Method POST
    Write-Host "✅ Account funded successfully" -ForegroundColor Green
    Start-Sleep 3
} catch {
    Write-Host "⚠️ Funding may have failed, but continuing with deployment..." -ForegroundColor Yellow
}

# Compile contract
Write-Host "📝 Compiling Move contract..." -ForegroundColor Yellow
try {
    $compileResult = aptos move compile 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✅ Contract compiled successfully" -ForegroundColor Green
    } else {
        Write-Host "❌ Compilation failed:" -ForegroundColor Red
        Write-Host $compileResult -ForegroundColor Red
        exit 1
    }
} catch {
    Write-Host "❌ Compilation error: $_" -ForegroundColor Red
    exit 1
}

# Deploy contract
Write-Host "🚀 Deploying contract to devnet..." -ForegroundColor Yellow
try {
    # Use echo to provide "no" response to the prompt
    $deployResult = echo "no" | aptos move publish --named-addresses TokenStandardLibrary=default 2>&1
    
    if ($deployResult -match "success" -or $deployResult -match "Success") {
        Write-Host "✅ CONTRACT DEPLOYED SUCCESSFULLY!" -ForegroundColor Green
        Write-Host "📡 Contract Address: 0x90b49213138e081b40ec990cab449a9805c90e4754eab3ccf8ffc64ae9386c93" -ForegroundColor Cyan
        Write-Host ""
        Write-Host "🎯 Next Steps:" -ForegroundColor Yellow
        Write-Host "1. Refresh your browser (F5)" -ForegroundColor White
        Write-Host "2. Connect your Petra wallet" -ForegroundColor White
        Write-Host "3. Initialize your token" -ForegroundColor White
        Write-Host "4. Register for tokens" -ForegroundColor White
        Write-Host "5. Start using all features!" -ForegroundColor White
    } else {
        Write-Host "❌ Deployment failed:" -ForegroundColor Red
        Write-Host $deployResult -ForegroundColor Red
        
        # Check if it's because contract already exists
        if ($deployResult -match "already published") {
            Write-Host "✅ Contract already deployed! You can proceed to use it." -ForegroundColor Green
        }
    }
} catch {
    Write-Host "❌ Deployment error: $_" -ForegroundColor Red
}

Write-Host ""
Write-Host "Press any key to continue..." -ForegroundColor Gray
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")

#!/usr/bin/env pwsh

# Complete TokenStandardLibrary Setup Script

Write-Host ""
Write-Host "🚀 TokenStandardLibrary Complete Setup" -ForegroundColor Green
Write-Host "=======================================" -ForegroundColor Green
Write-Host ""
Write-Host "This script will set up your complete token platform:" -ForegroundColor Cyan
Write-Host "1. Compile and test the Move smart contract" -ForegroundColor White
Write-Host "2. Set up the React frontend" -ForegroundColor White
Write-Host "3. Guide you through deployment" -ForegroundColor White
Write-Host ""

# Check prerequisites
Write-Host "🔍 Checking prerequisites..." -ForegroundColor Yellow

# Check Aptos CLI
try {
    $aptosVersion = aptos --version
    Write-Host "✅ Aptos CLI: $aptosVersion" -ForegroundColor Green
}
catch {
    Write-Host "❌ Aptos CLI not found. Please install it first." -ForegroundColor Red
    Write-Host "Visit: https://aptos.dev/tools/aptos-cli/install-cli/" -ForegroundColor Yellow
    exit 1
}

# Check Node.js
try {
    $nodeVersion = node --version
    Write-Host "✅ Node.js: $nodeVersion" -ForegroundColor Green
}
catch {
    Write-Host "❌ Node.js not found. Please install it first." -ForegroundColor Red
    Write-Host "Visit: https://nodejs.org/" -ForegroundColor Yellow
    exit 1
}

Write-Host ""

# Step 1: Smart Contract
Write-Host "📝 Step 1: Smart Contract Setup" -ForegroundColor Cyan
Write-Host "===============================" -ForegroundColor Cyan

Write-Host "Compiling Move package..." -ForegroundColor Yellow
try {
    aptos move compile --dev
    Write-Host "✅ Compilation successful!" -ForegroundColor Green
}
catch {
    Write-Host "❌ Compilation failed. Please check your Move code." -ForegroundColor Red
    Write-Host "Error details above. Fix the issues and run this script again." -ForegroundColor Yellow
    exit 1
}

Write-Host "Running tests..." -ForegroundColor Yellow
try {
    aptos move test --dev
    Write-Host "✅ All tests passed!" -ForegroundColor Green
}
catch {
    Write-Host "⚠️ Some tests failed. Please review the output above." -ForegroundColor Yellow
    $continue = Read-Host "Continue anyway? (y/N)"
    if ($continue -ne "y" -and $continue -ne "Y") {
        Write-Host "Setup cancelled. Fix the tests and try again." -ForegroundColor Yellow
        exit 0
    }
}

Write-Host ""

# Step 2: Frontend Setup
Write-Host "🎨 Step 2: Frontend Setup" -ForegroundColor Cyan
Write-Host "=========================" -ForegroundColor Cyan

if (!(Test-Path "frontend")) {
    Write-Host "❌ Frontend directory not found." -ForegroundColor Red
    exit 1
}

Set-Location "frontend"

Write-Host "Installing frontend dependencies..." -ForegroundColor Yellow
try {
    npm install --silent
    Write-Host "✅ Frontend dependencies installed!" -ForegroundColor Green
}
catch {
    Write-Host "❌ Failed to install dependencies." -ForegroundColor Red
    Set-Location ".."
    exit 1
}

Set-Location ".."

Write-Host ""

# Step 3: Deployment Guide
Write-Host "🚀 Step 3: Deployment" -ForegroundColor Cyan
Write-Host "=====================" -ForegroundColor Cyan

Write-Host "Your TokenStandardLibrary is ready!" -ForegroundColor Green
Write-Host ""

Write-Host "Next steps:" -ForegroundColor Yellow
Write-Host ""

Write-Host "1. Initialize Aptos Profile (if not done):" -ForegroundColor White
Write-Host "   aptos init --profile your-profile" -ForegroundColor Gray
Write-Host ""

Write-Host "2. Fund your account:" -ForegroundColor White
Write-Host "   aptos account fund-with-faucet --profile your-profile" -ForegroundColor Gray
Write-Host ""

Write-Host "3. Deploy the smart contract:" -ForegroundColor White
Write-Host "   aptos move publish --profile your-profile" -ForegroundColor Gray
Write-Host ""

Write-Host "4. Start the frontend:" -ForegroundColor White
Write-Host "   cd frontend" -ForegroundColor Gray
Write-Host "   npm start" -ForegroundColor Gray
Write-Host ""

Write-Host "5. In the frontend:" -ForegroundColor White
Write-Host "   - Connect your wallet" -ForegroundColor Gray
Write-Host "   - Enter your contract address" -ForegroundColor Gray
Write-Host "   - Initialize your token" -ForegroundColor Gray
Write-Host ""

$deployNow = Read-Host "Deploy the smart contract now? (y/N)"
if ($deployNow -eq "y" -or $deployNow -eq "Y") {
    Write-Host ""
    Write-Host "🚀 Deploying smart contract..." -ForegroundColor Yellow
    
    # Check if profile exists
    $profiles = aptos config show-profiles 2>$null
    if ($LASTEXITCODE -ne 0) {
        Write-Host "❌ No Aptos profiles found." -ForegroundColor Red
        Write-Host "Please run 'aptos init' to create a profile first." -ForegroundColor Yellow
    } else {
        try {
            aptos move publish --assume-yes
            Write-Host "✅ Smart contract deployed successfully!" -ForegroundColor Green
            
            $startFrontend = Read-Host "Start the frontend now? (y/N)"
            if ($startFrontend -eq "y" -or $startFrontend -eq "Y") {
                Write-Host ""
                Write-Host "🎨 Starting frontend..." -ForegroundColor Yellow
                Set-Location "frontend"
                npm start
            }
        }
        catch {
            Write-Host "❌ Deployment failed. Please check the error above." -ForegroundColor Red
        }
    }
}

if ($deployNow -ne "y" -and $deployNow -ne "Y") {
    $startFrontend = Read-Host "Start the frontend for testing? (y/N)"
    if ($startFrontend -eq "y" -or $startFrontend -eq "Y") {
        Write-Host ""
        Write-Host "🎨 Starting frontend..." -ForegroundColor Yellow
        Set-Location "frontend"
        npm start
    }
}

Write-Host ""
Write-Host "🎉 Setup complete!" -ForegroundColor Green
Write-Host ""
Write-Host "📖 Documentation:" -ForegroundColor Cyan
Write-Host "   - Main README.md - Complete project overview" -ForegroundColor White
Write-Host "   - frontend/README.md - Frontend-specific guide" -ForegroundColor White
Write-Host ""
Write-Host "🔧 Useful commands:" -ForegroundColor Cyan
Write-Host "   - aptos move compile --dev    # Compile contract" -ForegroundColor White
Write-Host "   - aptos move test --dev       # Run tests" -ForegroundColor White
Write-Host "   - cd frontend && npm start    # Start frontend" -ForegroundColor White
Write-Host ""
Write-Host "Need help? Check the README.md files or open an issue on GitHub." -ForegroundColor Yellow

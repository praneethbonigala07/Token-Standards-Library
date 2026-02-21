Write-Host ""
Write-Host "🚀 TokenStandardLibrary Launch" -ForegroundColor Green
Write-Host "==============================" -ForegroundColor Green
Write-Host ""

Write-Host "📝 Compiling Move contract..." -ForegroundColor Yellow
& aptos move compile --dev
if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ Compilation successful!" -ForegroundColor Green
} else {
    Write-Host "❌ Compilation failed" -ForegroundColor Red
    Read-Host "Press Enter to continue anyway"
}

Write-Host ""
Write-Host "🧪 Running tests..." -ForegroundColor Yellow
& aptos move test --dev
if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ All tests passed!" -ForegroundColor Green
} else {
    Write-Host "⚠️ Some tests failed, but continuing..." -ForegroundColor Yellow
}

Write-Host ""
Write-Host "🎨 Setting up frontend..." -ForegroundColor Yellow
Set-Location "frontend"

if (!(Test-Path "node_modules")) {
    Write-Host "Installing dependencies..." -ForegroundColor Yellow
    & npm install
    if ($LASTEXITCODE -ne 0) {
        Write-Host "❌ Failed to install dependencies" -ForegroundColor Red
        Read-Host "Press Enter to exit"
        exit 1
    }
}

Write-Host "✅ Frontend ready!" -ForegroundColor Green
Write-Host ""
Write-Host "🚀 Launching your TokenStandardLibrary platform..." -ForegroundColor Green
Write-Host ""
Write-Host "The application will open at: http://localhost:3000" -ForegroundColor Cyan
Write-Host ""
Write-Host "Quick Start Instructions:" -ForegroundColor Yellow
Write-Host "1. Connect your Petra wallet" -ForegroundColor White
Write-Host "2. Enter contract address (default: 0x42 for dev)" -ForegroundColor White
Write-Host "3. Initialize your token if you're the admin" -ForegroundColor White
Write-Host "4. Start managing your tokens!" -ForegroundColor White
Write-Host ""

Start-Process "http://localhost:3000"
& npm start

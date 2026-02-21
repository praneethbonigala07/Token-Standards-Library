# PowerShell script to start React frontend
Write-Host "🚀 TokenStandardLibrary Frontend Launcher" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

# Navigate to frontend directory
Set-Location "c:\Users\Sajida\Desktop\New Project\frontend"
Write-Host "📁 Current directory: $(Get-Location)" -ForegroundColor Green
Write-Host ""

# Check if port 3000 is available
$port3000 = Get-NetTCPConnection -LocalPort 3000 -ErrorAction SilentlyContinue
if ($port3000) {
    Write-Host "🔧 Port 3000 is in use. Clearing Node processes..." -ForegroundColor Yellow
    Get-Process -Name "node" -ErrorAction SilentlyContinue | Stop-Process -Force
    Start-Sleep -Seconds 3
}

Write-Host "🚀 Starting React development server..." -ForegroundColor Green
Write-Host "🌐 Browser will open at http://localhost:3000" -ForegroundColor Yellow
Write-Host ""
Write-Host "Press Ctrl+C to stop the server" -ForegroundColor Red
Write-Host ""

# Start the React server
Start-Process "http://localhost:3000"
npm start

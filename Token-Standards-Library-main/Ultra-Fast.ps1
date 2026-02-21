# Ultra Fast React Server Launcher
# Optimized for maximum speed

Write-Host "⚡ ULTRA FAST TOKEN LAUNCHER ⚡" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan

# Kill processes silently and fast
Write-Host "🔥 Clearing processes..." -ForegroundColor Yellow
Get-Process -Name "node" -ErrorAction SilentlyContinue | Stop-Process -Force
Get-Process -Name "npm" -ErrorAction SilentlyContinue | Stop-Process -Force

# Navigate to frontend
Set-Location "c:\Users\Sajida\Desktop\New Project\frontend"

# Set environment for speed
$env:NODE_OPTIONS = "--max-old-space-size=4096"
$env:FAST_REFRESH = "false"  
$env:GENERATE_SOURCEMAP = "false"
$env:ESLINT_NO_DEV_ERRORS = "true"

Write-Host "🚀 Starting optimized server..." -ForegroundColor Green

# Start browser immediately
Start-Process "http://localhost:3000"

# Start server in background for speed
Start-Process -FilePath "npm" -ArgumentList "start" -NoNewWindow

Write-Host "✅ Server starting at http://localhost:3000" -ForegroundColor Green
Write-Host "✅ Browser opened automatically" -ForegroundColor Green
Write-Host ""
Write-Host "Press any key to continue..." -ForegroundColor Yellow
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")

# Blog Admin Server Startup Script
Write-Host "🚀 Starting YouTube Downloader with Blog Integration..." -ForegroundColor Green

# Change to backend directory
Set-Location -Path "$PSScriptRoot\backend"
Write-Host "📁 Current directory: $(Get-Location)" -ForegroundColor Yellow

# Check if Node.js is available
try {
    $nodeVersion = node --version
    Write-Host "✅ Node.js version: $nodeVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ Error: Node.js not found. Please install Node.js first." -ForegroundColor Red
    Write-Host "   Download from: https://nodejs.org" -ForegroundColor Yellow
    Read-Host "Press Enter to exit"
    exit 1
}

# Install dependencies if needed
if (!(Test-Path "node_modules")) {
    Write-Host "📦 Installing dependencies..." -ForegroundColor Yellow
    npm install
    Write-Host ""
}

# Start the server
Write-Host "🌐 Starting server..." -ForegroundColor Green
Write-Host "📝 Admin panels will be available at:" -ForegroundColor Cyan
Write-Host "   • http://localhost:5000/admin-standalone (Recommended)" -ForegroundColor White
Write-Host "   • http://localhost:5000/admin-simple" -ForegroundColor White
Write-Host "   • http://localhost:5000/admin-advanced" -ForegroundColor White
Write-Host ""
Write-Host "🔗 Integration demo:" -ForegroundColor Cyan
Write-Host "   • http://localhost:5000/integration-demo" -ForegroundColor White
Write-Host ""
Write-Host "📱 Frontend blog:" -ForegroundColor Cyan
Write-Host "   • http://localhost:3000/blog (if React app is running)" -ForegroundColor White
Write-Host ""
Write-Host "⏹️  Press Ctrl+C to stop the server" -ForegroundColor Yellow
Write-Host ""

try {
    node server.js
} catch {
    Write-Host "❌ Error starting server: $_" -ForegroundColor Red
    Read-Host "Press Enter to exit"
}

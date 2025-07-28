@echo off
echo 🧪 YouTube Downloader - Comprehensive Feature Testing
echo.

cd /d "c:\Users\amitr\Desktop\website\download\backend"
echo Current directory: %CD%
echo.

echo Installing dependencies...
npm install --silent
echo.

echo Starting server with feature testing enabled...
echo.
echo 🧪 COMPREHENSIVE FEATURE TEST: http://localhost:5000/comprehensive-feature-test.html
echo 🔧 Admin Panel: http://localhost:5000/admin-advanced
echo 📹 Main App: http://localhost:5000
echo.
echo Server starting on port 5000...
echo Press Ctrl+C to stop
echo.

node server.js

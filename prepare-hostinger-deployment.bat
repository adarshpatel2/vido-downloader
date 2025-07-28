@echo off
echo ========================================
echo   HOSTINGER PREMIUM DEPLOYMENT PREP
echo ========================================
echo.
echo Preparing your YouTube Downloader project for Hostinger Premium hosting...
echo.

echo Step 1: Building Frontend for Production...
cd frontend
call npm run build
if %errorlevel% neq 0 (
    echo ERROR: Frontend build failed!
    pause
    exit /b 1
)
cd ..
echo ✅ Frontend built successfully!
echo.

echo Step 2: Creating deployment package...
if not exist "deployment" mkdir deployment
if not exist "deployment\backend" mkdir deployment\backend
if not exist "deployment\frontend" mkdir deployment\frontend

echo Copying backend files...
xcopy "backend\*" "deployment\backend\" /E /I /Y
echo Copying frontend build...
xcopy "frontend\build\*" "deployment\frontend\" /E /I /Y
echo Copying configuration files...
copy "package.json" "deployment\" 2>nul
copy "HOSTINGER-PREMIUM-DEPLOYMENT.md" "deployment\" 2>nul

echo.
echo Step 3: Creating .htaccess file...
(
echo # YouTube Downloader - Hostinger Premium Configuration
echo RewriteEngine On
echo.
echo # API routes to backend
echo RewriteRule ^api/^(.*)$ backend/server.js [L]
echo.
echo # Admin panel routes
echo RewriteRule ^admin-advanced$ backend/public/admin-advanced.html [L]
echo RewriteRule ^admin$ backend/public/admin-advanced.html [L]
echo RewriteRule ^integration-test$ backend/public/integration-test.html [L]
echo.
echo # Frontend routing for React Router
echo RewriteCond %%{REQUEST_FILENAME} !-f
echo RewriteCond %%{REQUEST_FILENAME} !-d
echo RewriteRule . frontend/index.html [L]
echo.
echo # Security headers
echo Header always set X-Content-Type-Options nosniff
echo Header always set X-Frame-Options DENY
echo Header always set X-XSS-Protection "1; mode=block"
echo Header always set Strict-Transport-Security "max-age=31536000; includeSubDomains"
) > "deployment\.htaccess"

echo.
echo ========================================
echo   DEPLOYMENT PACKAGE READY! 🚀
echo ========================================
echo.
echo Your project is ready for Hostinger Premium!
echo.
echo 📁 Files to upload: deployment\ folder contents
echo 🌐 Upload to: public_html\your-subdomain\
echo.
echo Next steps:
echo 1. Upload deployment\ folder contents to Hostinger
echo 2. Set up Node.js app in Hostinger control panel
echo 3. Configure environment variables
echo 4. Start the application
echo.
echo 📋 See HOSTINGER-PREMIUM-DEPLOYMENT.md for detailed instructions
echo.
echo ========================================
pause

# Hostinger Premium Web Hosting - Node.js Deployment Guide

## ✅ GREAT NEWS: Your Server WILL Run on Hostinger Premium!

Hostinger Premium Web Hosting includes Node.js support, which means your YouTube Downloader with Advanced Admin Panel will work perfectly!

## 🔧 Hostinger Premium Node.js Features:
- ✅ Node.js 18+ support
- ✅ NPM package installation
- ✅ Database connectivity (MySQL + external MongoDB)
- ✅ SSL certificates included
- ✅ Custom domain/subdomain support
- ✅ File upload capabilities

---

## 🚀 Step-by-Step Deployment Guide

### Step 1: Prepare Your Project for Production

#### A. Update Frontend API URLs
Edit `frontend/src/pages/Blog.js`:
```javascript
// Change this line:
const API_BASE_URL = process.env.REACT_APP_API_URL || 'http://localhost:5000/api';

// To this (replace with your subdomain):
const API_BASE_URL = process.env.REACT_APP_API_URL || 'https://your-subdomain.yoursite.com/api';
```

#### B. Create Production Environment File
Create `.env.production` in backend folder:
```env
NODE_ENV=production
PORT=3000
MONGODB_URI=mongodb+srv://username:password@cluster.mongodb.net/youtube-downloader
CORS_ORIGIN=https://your-subdomain.yoursite.com
```

#### C. Build Frontend for Production
```bash
cd frontend
npm run build
```

### Step 2: Upload to Hostinger

#### Method A: File Manager (Easy)
1. **Login to Hostinger Control Panel**
2. **Go to File Manager**
3. **Navigate to your subdomain folder** (usually `public_html/subdomain-name/`)
4. **Upload these files:**
   ```
   subdomain-folder/
   ├── backend/          (entire backend folder)
   ├── frontend/build/   (built React app)
   ├── package.json      (root package.json)
   └── .htaccess         (we'll create this)
   ```

#### Method B: Git Deployment (Recommended)
1. **Push project to GitHub**
2. **Use Hostinger Git integration**
3. **Auto-deploy from repository**

### Step 3: Configure Node.js on Hostinger

#### A. Access Node.js Settings
1. **Go to Hostinger Control Panel**
2. **Find "Node.js" section**
3. **Create new Node.js app**

#### B. Node.js App Configuration
```
App Name: youtube-downloader
Node.js Version: 18.x (or latest)
App Root: /public_html/subdomain-name/
Startup File: backend/server.js
```

#### C. Environment Variables (in Hostinger Node.js panel)
```
NODE_ENV=production
PORT=3000
MONGODB_URI=your-mongodb-connection-string
```

### Step 4: Install Dependencies
In Hostinger File Manager terminal or SSH:
```bash
cd /public_html/subdomain-name/backend
npm install --production
```

### Step 5: Configure Web Server

#### Create .htaccess file in subdomain root:
```apache
# Frontend routing (React)
RewriteEngine On
RewriteRule ^api/(.*)$ backend/server.js [L]
RewriteRule ^admin-advanced$ backend/public/admin-advanced.html [L]
RewriteRule ^admin$ backend/public/admin-advanced.html [L]
RewriteCond %{REQUEST_FILENAME} !-f
RewriteCond %{REQUEST_FILENAME} !-d
RewriteRule . frontend/build/index.html [L]

# Security headers
Header always set X-Content-Type-Options nosniff
Header always set X-Frame-Options DENY
Header always set X-XSS-Protection "1; mode=block"
```

### Step 6: Database Setup

#### Option A: MongoDB Atlas (Recommended)
1. **Create MongoDB Atlas account** (free tier available)
2. **Create cluster and database**
3. **Get connection string**
4. **Add to environment variables**

#### Option B: Hostinger MySQL (Alternative)
- Use for basic data storage
- Requires code modification to use MySQL instead of MongoDB

### Step 7: Start Your Application

#### In Hostinger Node.js Panel:
1. **Click "Start Application"**
2. **Monitor logs for errors**
3. **Test endpoints**

---

## 🔗 Final URL Structure

After deployment, your URLs will be:
```
Frontend:          https://subdomain.yoursite.com/
Admin Panel:       https://subdomain.yoursite.com/admin
API Endpoints:     https://subdomain.yoursite.com/api/posts
Blog Posts:        https://subdomain.yoursite.com/api/blog/posts
Integration Test:  https://subdomain.yoursite.com/integration-test
```

---

## 🧪 Testing Your Deployment

### Quick Health Checks:
1. **Frontend**: Visit your subdomain URL
2. **API**: Visit `https://subdomain.yoursite.com/api/posts`
3. **Admin Panel**: Visit `https://subdomain.yoursite.com/admin`
4. **Test Post Creation**: Create a post in admin, check if it appears on frontend

### Debug Tools:
- **Hostinger Error Logs**: Check Node.js application logs
- **Browser Console**: Check for API connection errors
- **Integration Test Page**: Use your custom test page

---

## ⚡ Performance Optimization

### For Hostinger Premium:
```javascript
// Add to backend/server.js (if not already present)
app.use(compression()); // Enable gzip compression
app.use(express.static('public', { maxAge: '1d' })); // Cache static files
```

### Frontend Optimization:
```bash
# Build with optimization
npm run build

# Check build size
du -sh frontend/build/
```

---

## 🔧 Troubleshooting Common Issues

### Issue 1: "Cannot connect to API"
**Solution**: 
- Check API URL in frontend
- Verify Node.js app is running
- Check CORS settings

### Issue 2: "Admin panel won't save posts"
**Solution**:
- Verify database connection
- Check environment variables
- Test API endpoints directly

### Issue 3: "Posts not appearing on frontend"
**Solution**:
- Check post status (must be 'published')
- Verify API endpoint `/api/blog/posts`
- Use integration test page

---

## 💡 Pro Tips for Hostinger Premium:

1. **Use CDN**: Enable Hostinger's CDN for faster loading
2. **SSL Certificate**: Auto-enabled with Premium plan
3. **Backups**: Enable automatic backups
4. **Monitoring**: Use Hostinger's uptime monitoring
5. **Caching**: Configure browser caching for static files

---

## 📞 Support Resources:

- **Hostinger Node.js Docs**: Available in control panel
- **MongoDB Atlas Support**: Free tier includes basic support
- **Your Integration Test Page**: Built-in debugging tools

## 🎯 Expected Results:

With Hostinger Premium Web Hosting:
- ✅ **Full functionality**: Video downloading, admin panel, blog
- ✅ **Real-time sync**: Admin posts appear instantly on frontend
- ✅ **Professional setup**: SSL, custom domain, fast loading
- ✅ **Scalable**: Can handle good traffic volume
- ✅ **Cost-effective**: All features in one hosting plan

Your YouTube Downloader with Advanced Admin Panel will work perfectly! 🚀

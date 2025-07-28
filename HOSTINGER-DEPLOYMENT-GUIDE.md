# Hostinger Deployment Guide for YouTube Downloader + Blog

## 🎯 Hostinger Subdomain Deployment Options

### Option 1: Shared Hosting (Static Frontend Only)
**If you have basic shared hosting plan:**

#### Files to Upload:
```
subdomain.yoursite.com/
├── Frontend built files (from npm run build)
├── Admin panel (works offline)
└── No backend server
```

#### Steps:
1. **Build Frontend:**
   ```bash
   cd frontend
   npm run build
   ```

2. **Upload to Hostinger:**
   - Upload contents of `frontend/build/` to your subdomain folder
   - Upload `backend/public/admin-advanced.html` as `admin.html`

3. **Update Admin Panel URLs:**
   - Admin panel will work in offline mode
   - Posts saved in browser storage

#### Result:
- ✅ Frontend blog works (with sample posts)
- ✅ Admin panel works (offline mode)
- ❌ No video downloading (needs backend)
- ⚠️ Posts only stored locally

---

### Option 2: VPS/Cloud Hosting (Full Stack)
**If you have VPS or Node.js hosting:**

#### Upload Structure:
```
subdomain.yoursite.com/
├── backend/          (Node.js server)
├── frontend/         (React app)
├── package.json
├── start scripts
└── All project files
```

#### Deployment Steps:

1. **Upload Project:**
   ```bash
   # Upload entire project to server
   scp -r project/ user@server:/path/to/subdomain/
   ```

2. **Install Dependencies:**
   ```bash
   cd /path/to/subdomain/backend
   npm install
   ```

3. **Set Environment Variables:**
   ```bash
   # Create .env file
   PORT=3000
   MONGODB_URI=mongodb://localhost:27017/youtube-downloader
   NODE_ENV=production
   ```

4. **Start Server:**
   ```bash
   # Using PM2 (recommended)
   npm install -g pm2
   pm2 start server.js --name "youtube-downloader"
   
   # Or direct start
   npm start
   ```

5. **Configure Domain:**
   - Point subdomain to your server IP
   - Set up reverse proxy if needed

#### Result:
- ✅ Full functionality
- ✅ Video downloading works
- ✅ Admin panel with database
- ✅ Real-time blog updates

---

## 🔧 Environment Configuration

### Production Environment Variables:
```env
# Server Configuration
PORT=3000
NODE_ENV=production

# Database (use MongoDB Atlas for cloud database)
MONGODB_URI=mongodb+srv://username:password@cluster.mongodb.net/youtube-downloader

# Security
SESSION_SECRET=your-secret-key
ADMIN_EMAIL=your-email@domain.com
ADMIN_PASSWORD=your-secure-password
```

### Frontend API Configuration:
Update `frontend/src/pages/Blog.js`:
```javascript
const API_BASE_URL = process.env.REACT_APP_API_URL || 'https://subdomain.yoursite.com/api';
```

---

## 🚀 Quick Start Commands

### For Shared Hosting:
```bash
# 1. Build frontend
cd frontend && npm run build

# 2. Upload build/* to subdomain root
# 3. Upload admin-advanced.html as admin/index.html
```

### For VPS Hosting:
```bash
# 1. Upload project
# 2. Install and start
cd backend
npm install
npm start

# 3. Setup frontend
cd ../frontend
npm install
npm run build
```

---

## 📊 Hosting Plan Recommendations:

### Shared Hosting:
- **Cost**: $2-5/month
- **Pros**: Cheap, easy setup
- **Cons**: No backend functionality
- **Best For**: Blog-only sites

### VPS Hosting:
- **Cost**: $10-20/month  
- **Pros**: Full functionality
- **Cons**: Requires server management
- **Best For**: Full-featured applications

### Cloud Hosting:
- **Cost**: $15-30/month
- **Pros**: Managed, scalable
- **Cons**: More expensive
- **Best For**: Production applications

---

## 🔍 Testing Your Deployment:

### Health Check URLs:
- **Frontend**: `https://subdomain.yoursite.com`
- **API Status**: `https://subdomain.yoursite.com/api/posts`
- **Admin Panel**: `https://subdomain.yoursite.com/admin`

### Quick Tests:
```bash
# Test API endpoint
curl https://subdomain.yoursite.com/api/posts

# Test admin panel
curl https://subdomain.yoursite.com/admin-advanced
```

---

## ⚠️ Important Notes:

1. **Database**: Use MongoDB Atlas (cloud) for production
2. **File Storage**: Ensure write permissions for uploads
3. **Domain**: Update CORS settings for your subdomain
4. **SSL**: Enable HTTPS for security
5. **Backups**: Regular database and file backups

## 📞 Support:

If you encounter issues:
1. Check Hostinger hosting plan capabilities
2. Verify Node.js support
3. Contact Hostinger support for Node.js setup
4. Consider upgrading to VPS if needed

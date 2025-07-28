# Installation Guide

## Prerequisites

1. **Node.js**: Download and install from [nodejs.org](https://nodejs.org/)
2. **MongoDB**: Choose one of the following options:

### Option 1: Local MongoDB Installation
- Download MongoDB Community Server from [mongodb.com](https://www.mongodb.com/try/download/community)
- Follow the installation instructions for Windows
- Start MongoDB service

### Option 2: MongoDB Atlas (Cloud Database)
- Create a free account at [mongodb.com/atlas](https://www.mongodb.com/atlas)
- Create a new cluster
- Get your connection string
- Update the `MONGODB_URI` in `backend/.env`

## Quick Start

### Method 1: Using the Startup Script (Windows)
1. Double-click `start.bat`
2. Follow the prompts

### Method 2: Manual Installation
1. Open PowerShell or Command Prompt
2. Navigate to the project directory
3. Run the following commands:

```bash
# Install all dependencies
npm run install-all

# Start both frontend and backend
npm run dev
```

## Environment Configuration

### Backend Configuration (`backend/.env`)
```
PORT=5000
MONGODB_URI=mongodb://localhost:27017/youtube-downloader
CLIENT_URL=http://localhost:3000
NODE_ENV=development
```

### Frontend Configuration (`frontend/.env`)
```
REACT_APP_API_URL=http://localhost:5000/api
```

## Accessing the Application

Once started, the application will be available at:
- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost:5000/api

## Troubleshooting

### MongoDB Connection Issues
- **Local MongoDB**: Ensure the MongoDB service is running
- **MongoDB Atlas**: Check your connection string and network access settings

### Port Already in Use
- If port 3000 or 5000 is already in use, update the PORT environment variables
- Or kill the process using those ports

### Module Not Found Errors
- Run `npm run install-all` to ensure all dependencies are installed
- Delete `node_modules` folders and run the install command again

### CORS Errors
- Ensure the `CLIENT_URL` in backend `.env` matches your frontend URL
- Check that both frontend and backend are running

## Next Steps

1. Test the application with a YouTube video URL
2. Check the download history functionality
3. Explore the MongoDB database to see stored download records
4. Customize the styling and features as needed

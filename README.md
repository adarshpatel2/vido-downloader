# YouTube Video Downloader

A full-stack web application for downloading YouTube videos built with React.js, Node.js, Express, and MongoDB.

## Features

- 🎥 Download YouTube videos by URL
- 📊 View video information (title, duration, author, views)
- 🎯 Select video quality/format
- 📝 Download history tracking
- 🔒 Rate limiting and security features
- 📱 Responsive design
- ⚡ Real-time download progress

## Tech Stack

### Frontend
- **React.js** - User interface
- **Axios** - HTTP client
- **Lucide React** - Icons
- **CSS3** - Styling with responsive design

### Backend
- **Node.js** - Runtime environment
- **Express.js** - Web framework
- **MongoDB** - Database
- **Mongoose** - ODM for MongoDB
- **ytdl-core** - YouTube video downloading
- **Helmet** - Security middleware
- **CORS** - Cross-origin resource sharing
- **Express Rate Limit** - Rate limiting

## Project Structure

```
youtube-downloader/
├── backend/                 # Node.js/Express API
│   ├── server.js           # Main server file
│   ├── package.json        # Backend dependencies
│   └── .env               # Backend environment variables
├── frontend/               # React.js application
│   ├── src/
│   │   ├── components/    # React components
│   │   │   ├── VideoDownloader.js
│   │   │   ├── VideoDownloader.css
│   │   │   ├── DownloadHistory.js
│   │   │   └── DownloadHistory.css
│   │   ├── App.js         # Main App component
│   │   ├── App.css        # Global styles
│   │   └── index.js       # Entry point
│   ├── package.json       # Frontend dependencies
│   └── .env              # Frontend environment variables
├── .github/
│   └── copilot-instructions.md
└── README.md
```

## Prerequisites

Before running this application, make sure you have the following installed:

- **Node.js** (version 14 or higher)
- **npm** or **yarn**
- **MongoDB** (local installation or MongoDB Atlas)

## Installation & Setup

### 1. Clone the Repository

```bash
git clone <your-repo-url>
cd youtube-downloader
```

### 2. Backend Setup

```bash
# Navigate to backend directory
cd backend

# Install dependencies
npm install

# Create .env file and configure environment variables
# Copy .env.example to .env and update values
cp .env.example .env

# Start the backend server
npm run dev
```

### 3. Frontend Setup

```bash
# Open a new terminal and navigate to frontend directory
cd frontend

# Install dependencies
npm install

# Create .env file and configure environment variables
# Copy .env.example to .env and update values
cp .env.example .env

# Start the frontend development server
npm start
```

### 4. Database Setup

#### Option 1: Local MongoDB
1. Install MongoDB on your system
2. Start MongoDB service
3. The application will connect to `mongodb://localhost:27017/youtube-downloader`

#### Option 2: MongoDB Atlas (Cloud)
1. Create a MongoDB Atlas account
2. Create a new cluster
3. Get your connection string
4. Update `MONGODB_URI` in backend/.env

## Environment Variables

### Backend (.env)
```
PORT=5000
MONGODB_URI=mongodb://localhost:27017/youtube-downloader
CLIENT_URL=http://localhost:3000
NODE_ENV=development
```

### Frontend (.env)
```
REACT_APP_API_URL=http://localhost:5000/api
```

## API Endpoints

### GET /api/health
- Health check endpoint
- Returns server status

### POST /api/video-info
- Get YouTube video information
- Body: `{ "url": "youtube_video_url" }`
- Returns: Video metadata and available formats

### POST /api/download
- Download YouTube video
- Body: `{ "url": "youtube_video_url", "quality": "format_itag" }`
- Returns: Video file stream

### GET /api/history
- Get download history
- Returns: Array of recent downloads

## Usage

1. **Start the application**:
   - Backend: `cd backend && npm run dev`
   - Frontend: `cd frontend && npm start`

2. **Access the application**:
   - Open your browser and go to `http://localhost:3000`

3. **Download a video**:
   - Paste a YouTube URL in the input field
   - Click "Get Info" to fetch video details
   - Select desired quality/format
   - Click "Download Video"

4. **View history**:
   - Check the download history section to see previous downloads

## Security Features

- **Rate Limiting**: Prevents abuse with configurable request limits
- **CORS Protection**: Configured for specific origins
- **Helmet**: Security headers middleware
- **Input Validation**: URL validation and sanitization
- **Error Handling**: Comprehensive error handling and logging

## Legal Notice

**Important**: This application is for educational purposes only. Please respect YouTube's Terms of Service and copyright laws. Only download videos that you have permission to download or that are in the public domain.

## Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## Troubleshooting

### Common Issues

1. **Backend won't start**:
   - Check if MongoDB is running
   - Verify environment variables in `.env`
   - Check if port 5000 is available

2. **Frontend won't connect to backend**:
   - Ensure backend is running on port 5000
   - Check CORS configuration
   - Verify API URL in frontend `.env`

3. **Video download fails**:
   - Check if the YouTube URL is valid
   - Some videos may have restrictions
   - Check server logs for detailed error messages

4. **MongoDB connection issues**:
   - Verify MongoDB is running
   - Check connection string format
   - For Atlas: Check network access and database user permissions

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Disclaimer

This tool is intended for personal use and educational purposes. Please respect content creators' rights and YouTube's Terms of Service. The developers are not responsible for any misuse of this application.

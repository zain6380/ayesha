# NetPulse - Network Speed & Latency Analyzer Dashboard

A modern, professional, and highly interactive network monitoring platform built with Node.js, Express, MongoDB, and Socket.io.

## Features

### 🚀 Core Functionality
- **Real-time Speed Testing** - Download/Upload speed measurements
- **Ping & Latency Analysis** - Comprehensive network latency testing
- **Packet Loss Detection** - Network reliability monitoring
- **Historical Data** - Complete test history with analytics
- **Real-time Updates** - Live data updates via WebSocket

### 📊 Dashboard & Analytics
- **Interactive Charts** - Line, bar, and pie charts with Chart.js
- **Performance Metrics** - Real-time network statistics
- **Admin Panel** - System analytics and monitoring
- **Export Functionality** - CSV/PDF report generation

### 🎨 Modern UI/UX
- **Clean Design** - Minimalistic, tech-focused interface
- **Responsive Layout** - Mobile, tablet, and desktop friendly
- **Color Theme** - Blue (#1E90FF), White, Light Gray (#F5F5F5)
- **Interactive Elements** - Hover animations, loading states
- **Professional Icons** - Font Awesome integration

## Technology Stack

### Backend
- **Node.js** - Runtime environment
- **Express.js** - Web framework
- **MongoDB** - Database for test results
- **Socket.io** - Real-time communication
- **Mongoose** - MongoDB object modeling

### Frontend
- **HTML5/CSS3** - Modern web standards
- **JavaScript ES6+** - Client-side functionality
- **Chart.js** - Data visualization
- **Font Awesome** - Icon library
- **Google Fonts** - Typography (Inter)

## Installation & Setup

### Prerequisites
- Node.js (v14 or higher)
- MongoDB (v4.4 or higher)
- npm or yarn package manager

### Installation Steps

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd NetPulse
   ```

2. **Install dependencies**
   ```bash
   npm install
   ```

3. **Start MongoDB**
   ```bash
   # Windows
   net start MongoDB
   
   # macOS/Linux
   sudo systemctl start mongod
   ```

4. **Configure environment**
   ```bash
   # Copy .env file and adjust settings if needed
   cp .env.example .env
   ```

5. **Start the application**
   ```bash
   # Development mode
   npm run dev
   
   # Production mode
   npm start
   ```

6. **Access the application**
   - Open browser to `http://localhost:3000`
   - Dashboard: `http://localhost:3000/dashboard.html`
   - Speed Test: `http://localhost:3000/speed-test.html`
   - Admin Panel: `http://localhost:3000/admin.html`

## API Endpoints

### Speed Testing
- `POST /api/speed-test` - Start speed test
- `GET /api/dashboard-stats` - Get dashboard statistics

### Ping Testing
- `POST /api/ping-test` - Start ping test with custom parameters

### Data Management
- `GET /api/test-history` - Retrieve test history
- `GET /api/admin/analytics` - Admin analytics data

### WebSocket Events
- `speedTestResult` - Real-time speed test updates
- `pingResult` - Real-time ping test updates

## Pages Overview

### 1. Home Page (`index.html`)
- Landing page with feature overview
- Quick network stats display
- Call-to-action buttons for testing

### 2. Dashboard (`dashboard.html`)
- Real-time network metrics
- Interactive charts and graphs
- Recent test history
- Performance trends

### 3. Speed Test (`speed-test.html`)
- Download/Upload speed testing
- Progress tracking with animations
- Results display with recommendations
- Performance alerts

### 4. Ping Test (`ping-test.html`)
- Customizable ping testing
- Real-time ping results
- Packet loss analysis
- Interactive charts

### 5. History (`history.html`)
- Complete test history
- Search and filtering
- Export functionality (CSV/PDF)
- Detailed test information

### 6. Admin Panel (`admin.html`)
- System analytics
- User activity monitoring
- Server performance metrics
- Top servers analysis

## Database Schema

### TestResult Collection
```javascript
{
  type: String,           // 'speed' or 'ping'
  downloadSpeed: Number,  // Mbps
  uploadSpeed: Number,    // Mbps
  ping: Number,          // milliseconds
  packetLoss: Number,    // percentage
  server: String,        // test server
  timestamp: Date,       // test time
  userAgent: String      // client info
}
```

## Configuration

### Environment Variables
- `PORT` - Server port (default: 3000)
- `MONGODB_URI` - MongoDB connection string
- `NODE_ENV` - Environment mode

### Customization
- Colors: Modify CSS variables in `style.css`
- Charts: Configure Chart.js options in respective JS files
- API: Extend endpoints in `server.js`

## Performance Features

### Speed Test Accuracy
- Multiple server selection
- Bandwidth calculation algorithms
- Network latency compensation
- Real-time progress tracking

### Ping Test Reliability
- Configurable packet count
- Timeout handling
- Packet loss calculation
- Statistical analysis

## Browser Support
- Chrome 70+
- Firefox 65+
- Safari 12+
- Edge 79+

## Contributing
1. Fork the repository
2. Create feature branch
3. Commit changes
4. Push to branch
5. Create Pull Request

## License
MIT License - see LICENSE file for details

## Support
- Email: support@netpulse.com
- Documentation: [Project Wiki]
- Issues: [GitHub Issues]

## Version History
- **v1.0.0** - Initial release with core features
- Real-time testing capabilities
- Modern responsive design
- MongoDB integration
- Admin analytics panel

---

**NetPulse v1.0.0** - Professional Network Monitoring Platform
© 2024 All rights reserved
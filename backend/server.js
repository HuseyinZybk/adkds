const express = require('express');
const cors = require('cors');
const bodyParser = require('body-parser');
const path = require('path');
require('dotenv').config();

const app = express();
const PORT = process.env.PORT || 3000;

// Enhanced CORS configuration for cloud/proxy environments
app.use(cors({
  origin: true, // Allow all origins
  credentials: true,
  methods: ['GET', 'POST', 'PUT', 'DELETE', 'OPTIONS'],
  allowedHeaders: ['Content-Type', 'Authorization', 'X-Requested-With']
}));

// Request logging
app.use((req, res, next) => {
  console.log(`${new Date().toISOString()} - ${req.method} ${req.path}`);
  next();
});

// Middleware
app.use(bodyParser.json());
app.use(bodyParser.urlencoded({ extended: true }));

// Static files - serve from ../frontend/public
app.use(express.static(path.join(__dirname, '../frontend/public')));

// API Routes
app.use('/api/stores', require('./routes/stores'));
app.use('/api/dashboard', require('./routes/dashboard'));
app.use('/api/employees', require('./routes/employees'));
app.use('/api/whatif', require('./routes/whatif'));
app.use('/api/kpi', require('./routes/kpi'));

// Health check
app.get('/api/health', (req, res) => {
  res.json({ status: 'ok', message: 'Server is running' });
});

// Serve index.html for root path
app.get('/', (req, res) => {
  res.sendFile(path.join(__dirname, '../frontend/public', 'index.html'));
});

// Catch-all route - serve index.html for any unmatched routes
app.get('*', (req, res) => {
  // If it's not an API route, serve the frontend
  if (!req.path.startsWith('/api')) {
    res.sendFile(path.join(__dirname, '../frontend/public', 'index.html'));
  }
});

// Error handling middleware
app.use((err, req, res, next) => {
  console.error('Error:', err);
  res.status(500).json({ 
    success: false, 
    error: 'Internal server error',
    message: err.message 
  });
});

// Start server
// Also try to listen on port 8001 for backend API requests (Emergent platform)
const BACKEND_PORT = 8001;

// Start main server
const mainServer = app.listen(PORT, '0.0.0.0', () => {
  console.log(`\n🚀 Retail DSS Server is running`);
  console.log(`📍 Frontend URL: http://localhost:${PORT}`);
  console.log(`📊 Dashboard: http://localhost:${PORT}/dashboard.html`);
  console.log(`🗺️  Store Map: http://localhost:${PORT}/map.html`);
  console.log(`👥 Workforce: http://localhost:${PORT}/workforce.html`);
  console.log(`🎯 What-If: http://localhost:${PORT}/whatif.html\n`);
});

// Also listen on port 8001 for API requests (Emergent backend routing)
const backendApp = express();
backendApp.use(cors({
  origin: true,
  credentials: true,
  methods: ['GET', 'POST', 'PUT', 'DELETE', 'OPTIONS'],
  allowedHeaders: ['Content-Type', 'Authorization', 'X-Requested-With']
}));
backendApp.use((req, res, next) => {
  console.log(`[8001] ${new Date().toISOString()} - ${req.method} ${req.path}`);
  next();
});
backendApp.use(bodyParser.json());
backendApp.use(bodyParser.urlencoded({ extended: true }));

// Mount API routes on backend port
backendApp.use('/api/stores', require('./routes/stores'));
backendApp.use('/api/dashboard', require('./routes/dashboard'));
backendApp.use('/api/employees', require('./routes/employees'));
backendApp.use('/api/whatif', require('./routes/whatif'));
backendApp.use('/api/kpi', require('./routes/kpi'));
backendApp.get('/api/health', (req, res) => {
  res.json({ status: 'ok', message: 'Backend server is running on port 8001' });
});

const backendServer = backendApp.listen(BACKEND_PORT, '0.0.0.0', () => {
  console.log(`🔧 Backend API Server also listening on port ${BACKEND_PORT} for Emergent preview routing\n`);
});

module.exports = app;

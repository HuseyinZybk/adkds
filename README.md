# 🏪 Retail DSS - Location-Based Profitability Prediction System

**Konum Bazlı Kârlılık ve Verimlilik Analiz Sistemi**

[![Node.js](https://img.shields.io/badge/Node.js-18+-green.svg)](https://nodejs.org/)
[![Express](https://img.shields.io/badge/Express-4.18-blue.svg)](https://expressjs.com/)
[![MySQL](https://img.shields.io/badge/MySQL-5.7+-orange.svg)](https://www.mysql.com/)
[![License](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

## 📊 Overview

A comprehensive Decision Support System for retail management featuring location-based profitability analysis, workforce productivity tracking, and what-if scenario simulation.

### Key Features:

- 📍 **Interactive Store Map** - Visualize all store locations with Leaflet
- 💰 **Profitability Analysis** - Track revenue, profit, and margins by location
- 👥 **Workforce Productivity** - Monitor employee performance and efficiency
- 🎯 **What-If Simulator** - Predict profitability for new store locations
- 📈 **Executive Dashboard** - 7 advanced charts for data visualization
- 🗺️ **Store Details** - Comprehensive information for each location

## 🎥 Demo

**Access the live application:**
- Preview URL: `https://c16fe9a8-332e-4cd7-a6f2-312b001c8622.preview.emergentagent.com`

**Pages:**
- Homepage: `/`
- Dashboard: `/dashboard.html`
- Store Map: `/map.html`
- Workforce: `/workforce.html`
- What-If Simulator: `/whatif.html`

## 🏗️ Architecture

```
┌─────────────────┐
│   Frontend      │ (HTML/CSS/JS + Chart.js + Leaflet)
│   Port 3000     │
└────────┬────────┘
         │
    API Calls
         │
┌────────┴────────┐
│   Backend       │ (Node.js + Express)
│   Port 8001     │ (Dual port for preview routing)
└────────┬────────┘
         │
   MySQL Queries
         │
┌────────┴────────┐
│   MySQL DB      │ (MariaDB)
│   retail_dss    │
└─────────────────┘
```

## 🚀 Quick Start

### Prerequisites:

- **Node.js** 18+ ([Download](https://nodejs.org/))
- **Yarn** package manager
- **MySQL** 5.7+ or MariaDB 10+

### Installation:

1. **Clone the repository:**
   ```bash
   git clone https://github.com/yourusername/retail-dss.git
   cd retail-dss
   ```

2. **Install backend dependencies:**
   ```bash
   cd backend
   yarn install
   ```

3. **Set up database:**
   ```bash
   # Create database
   mysql -u root -p
   CREATE DATABASE retail_dss;
   EXIT;

   # Import schema
   mysql -u root -p retail_dss < ../sql/retail_dss.sql
   ```

4. **Configure environment:**
   ```bash
   # Copy example config
   cp .env.example .env
   
   # Edit with your database credentials
   nano .env
   ```

5. **Start the server:**
   ```bash
   yarn start
   ```

6. **Open your browser:**
   ```
   http://localhost:3000
   ```

## 📁 Project Structure

```
retail-dss/
├── backend/                  # Node.js backend application
│   ├── server.js            # Main server file (dual port: 3000 + 8001)
│   ├── package.json         # Backend dependencies
│   ├── .env                 # Environment variables (not in git)
│   ├── .env.example         # Environment template
│   ├── routes/              # API route handlers
│   │   ├── stores.js        # Store management APIs
│   │   ├── dashboard.js     # Dashboard data APIs
│   │   ├── employees.js     # Employee performance APIs
│   │   ├── whatif.js        # Scenario simulation APIs
│   │   └── kpi.js           # KPI tracking APIs
│   └── src/                 # Backend services
│       ├── db.js            # MySQL connection pool
│       └── predictor.js     # ML prediction service (Turkish)
├── frontend/                 # Frontend static files
│   ├── package.json         # Frontend config
│   └── public/              # Static HTML/CSS/JS
│       ├── index.html       # Homepage
│       ├── dashboard.html   # Executive dashboard (7 charts)
│       ├── map.html         # Interactive store map
│       ├── workforce.html   # Employee productivity
│       ├── whatif.html      # Scenario simulator
│       ├── diagnostic.html  # API connection tester
│       ├── css/             # Stylesheets
│       │   └── style.css
│       └── js/              # JavaScript utilities
│           └── common.js
├── sql/                      # Database schema
│   └── retail_dss.sql       # Complete database with sample data
├── README.md                 # This file
├── DEPLOYMENT_STRUCTURE.md   # Deployment guide
└── GITHUB_EXPORT_GUIDE.md   # GitHub integration guide
```

## 🗄️ Database Schema

### Tables:

- **stores** - Store master data (5 stores in İzmir)
- **employees** - Employee data with performance metrics (100 employees)
- **sales_monthly** - Monthly sales metrics (6 months)
- **hr_monthly** - Monthly HR metrics (6 months)
- **market_factors_monthly** - Market data
- **whatif_scenarios** - Saved what-if simulations
- **model_predictions** - ML prediction results

### Views:

- **vw_employee_performance** - Employee efficiency rankings
- **vw_store_monthly_kpi** - Store performance KPIs

### Sample Data:

- ✅ 5 Active Stores (Alsancak, Bornova, Karşıyaka, Buca, Balçova)
- ✅ 100 Employees with performance data
- ✅ 30 Sales records (6 months × 5 stores)
- ✅ 30 HR records (6 months × 5 stores)
- ✅ Total Revenue: ₺12.75M/month
- ✅ Total Profit: ₺4.67M/month

## 📡 API Endpoints

### Health & Status:
```
GET  /api/health              - Server health check
```

### Stores:
```
GET  /api/stores              - Get all stores
GET  /api/stores/:id          - Get store details with metrics
```

### Dashboard:
```
GET  /api/dashboard/summary   - Dashboard KPIs and trends
```

### Employees:
```
GET  /api/employees/performance        - Employee performance data
GET  /api/employees/by-store           - Employees grouped by store
```

### What-If Simulator:
```
POST /api/whatif              - Run scenario simulation
GET  /api/whatif/history      - Get saved scenarios
```

### KPIs:
```
GET  /api/kpi/monthly         - Monthly KPI view
GET  /api/kpi/comparison      - Store comparison data
```

## 🎨 Features in Detail

### 1. Executive Dashboard

**7 Advanced Charts:**
- Revenue & Profit Trends (Line Chart)
- Store Comparison (Bar Chart)
- Customer Traffic (Line Chart)
- Profit Margin Distribution (Doughnut Chart) ✨
- Revenue vs Profit Relationship (Scatter Plot) ✨
- Online Sales Share (Polar Area Chart) ✨
- Store Performance Radar (Radar Chart) ✨

**KPIs:**
- Total Revenue
- Net Profit
- Customer Traffic
- Average Basket Size

### 2. Interactive Store Map

**Features:**
- Leaflet-powered interactive map
- 5 stores with numbered markers
- Clickable popups with store information
- **Store Details Modal** with:
  - Basic info (name, address, location)
  - Latest performance metrics
  - Employee summary
  - 6-month historical data
  - Google Maps integration

### 3. Workforce Productivity

**Analysis:**
- Employee performance rankings
- Efficiency metrics (Revenue/Salary ratio)
- Performance categories:
  - ⭐ Yıldız Personel (Star Performer) - 6x+ efficiency
  - ✓ Verimli (Efficient) - 4-6x efficiency
  - ⚠ Geliştirilmeli (Needs Improvement) - <4x efficiency
- Store-level workforce comparison
- Filterable by store and performance status

### 4. What-If Scenario Simulator

**Capabilities:**
- Interactive map for location selection
- Parameter inputs:
  - Rent cost
  - Expected customer traffic
  - Staff count and wages
  - Competition index
  - Online sales share
- **Predictions** (in Turkish):
  - Revenue forecast
  - Profit projection
  - Profit margin
  - Risk assessment (Low/Medium/High)
  - Performance classification (A/B/C-Tier)
  - Staff recommendations
  - Action recommendations
- Scenario history tracking

## 🌍 Localization

**Turkish Language Support:**
- ✅ All UI elements in Turkish
- ✅ What-If recommendations in Turkish
- ✅ Error messages in Turkish
- ✅ Chart labels and tooltips in Turkish
- ✅ Currency formatting (₺ TRY)
- ✅ Number formatting (tr-TR locale)

## 🔧 Configuration

### Environment Variables (.env):

```env
# Database
DB_HOST=127.0.0.1
DB_PORT=3306
DB_USER=retail_user
DB_PASSWORD=your_password_here
DB_NAME=retail_dss

# Server
PORT=3000
NODE_ENV=development
```

### Dual Port Configuration:

The server runs on **two ports**:
- **Port 3000**: Full application (frontend + APIs)
- **Port 8001**: Backend APIs only (for Emergent preview routing)

This dual-port setup resolves HTTP 520 errors in cloud environments.

## 📦 Dependencies

### Backend:
- **express** ^4.18.2 - Web framework
- **mysql2** ^3.6.5 - MySQL client with promises
- **dotenv** ^16.3.1 - Environment variables
- **cors** ^2.8.5 - CORS middleware
- **body-parser** ^1.20.2 - Request body parsing

### Frontend:
- **Bootstrap 5** - UI framework
- **Chart.js 4** - Data visualization
- **Leaflet** - Interactive maps
- **Bootstrap Icons** - Icon library

## 🧪 Testing

### Manual Testing:

1. **API Health:**
   ```bash
   curl http://localhost:3000/api/health
   ```

2. **Store Data:**
   ```bash
   curl http://localhost:3000/api/stores
   ```

3. **Dashboard:**
   ```bash
   curl http://localhost:3000/api/dashboard/summary
   ```

4. **What-If Simulation:**
   ```bash
   curl -X POST http://localhost:3000/api/whatif \
     -H "Content-Type: application/json" \
     -d '{"lat":38.45,"lng":27.15,"rent_cost":50000,"expected_traffic":5000,"staff_count":10,"avg_wage":28000}'
   ```

### Diagnostic Page:

Open: `http://localhost:3000/diagnostic.html`

- Automatically tests all APIs
- Shows response times
- Displays success/failure status
- Tests What-If simulation

## 🚢 Deployment

### Emergent Platform:

**Prerequisites:**
- Backend at `/app/backend/`
- Backend `.env` at `/app/backend/.env`
- Frontend at `/app/frontend/`
- Dual port configuration (3000 + 8001)

**Structure matches Emergent requirements** ✅

See [DEPLOYMENT_STRUCTURE.md](DEPLOYMENT_STRUCTURE.md) for details.

### Production Checklist:

- [ ] Update `NODE_ENV=production` in `.env`
- [ ] Configure production database credentials
- [ ] Set up SSL/HTTPS
- [ ] Configure CORS for production domain
- [ ] Set up monitoring and logging
- [ ] Configure backup strategy
- [ ] Test all APIs in production
- [ ] Verify both ports are accessible

## 🐛 Troubleshooting

### Issue: "Cannot connect to database"

**Solution:**
- Verify MySQL is running: `ps aux | grep mysql`
- Check credentials in `.env`
- Test connection: `mysql -u retail_user -p retail_dss`

### Issue: "Port already in use"

**Solution:**
```bash
# Find process using port 3000
lsof -ti:3000 | xargs kill -9

# Or use different port
PORT=3001 yarn start
```

### Issue: "Frontend files not loading"

**Solution:**
- Verify path in `server.js`: `'../frontend/public'`
- Check files exist: `ls frontend/public/`
- Clear browser cache

### Issue: "HTTP 520 errors"

**Solution:**
- Ensure both ports (3000 and 8001) are running
- Check CORS configuration
- Verify backend `.env` file exists

## 📚 Documentation

- [DEPLOYMENT_STRUCTURE.md](DEPLOYMENT_STRUCTURE.md) - Deployment guide
- [DEPLOYMENT_FIX.md](DEPLOYMENT_FIX.md) - Build error fixes
- [GITHUB_EXPORT_GUIDE.md](GITHUB_EXPORT_GUIDE.md) - GitHub integration
- [DEPLOYMENT_HEALTH_CHECK_REPORT.md](DEPLOYMENT_HEALTH_CHECK_REPORT.md) - Health check results

## 🤝 Contributing

Contributions are welcome! Please:

1. Fork the repository
2. Create a feature branch: `git checkout -b feature/amazing-feature`
3. Commit your changes: `git commit -m 'Add amazing feature'`
4. Push to branch: `git push origin feature/amazing-feature`
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License.

## 🙏 Acknowledgments

- Built with [Emergent AI](https://emergentagent.com)
- Inspired by the kds-proje project
- Charts powered by [Chart.js](https://www.chartjs.org/)
- Maps powered by [Leaflet](https://leafletjs.com/)
- UI framework: [Bootstrap 5](https://getbootstrap.com/)

## 📞 Support

For issues and questions:
- Open an issue on GitHub
- Check [GITHUB_EXPORT_GUIDE.md](GITHUB_EXPORT_GUIDE.md) for common problems
- Review [Troubleshooting](#-troubleshooting) section

## 🎯 Roadmap

- [ ] Add user authentication
- [ ] Implement real machine learning models
- [ ] Add export to PDF/Excel functionality
- [ ] Create mobile-responsive version
- [ ] Add multi-language support (EN/TR)
- [ ] Integrate with external data sources
- [ ] Add real-time notifications
- [ ] Implement advanced forecasting

---

**Built with ❤️ for retail decision-making**

🚀 **Ready to deploy!**

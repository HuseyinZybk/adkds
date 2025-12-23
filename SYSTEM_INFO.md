# Retail DSS - System Information & Quick Start Guide

## 🎉 System Successfully Deployed!

Your **Location-Based Profitability Prediction and Workforce Productivity** Decision Support System is now live and fully operational.

---

## 📊 System Overview

This is a comprehensive decision support system designed for retail company CEOs to make data-driven decisions about:
- Store location profitability
- Workforce productivity
- New store location planning
- Performance analysis and trends

---

## 🌐 Access URLs

### **Main Application**
- **Homepage**: http://localhost:3000
- **Dashboard**: http://localhost:3000/dashboard.html
- **Store Map**: http://localhost:3000/map.html
- **Workforce Productivity**: http://localhost:3000/workforce.html
- **What-If Simulator**: http://localhost:3000/whatif.html

### **API Endpoints**
- Health Check: http://localhost:3000/api/health
- Stores: http://localhost:3000/api/stores
- Dashboard Summary: http://localhost:3000/api/dashboard/summary
- Employee Performance: http://localhost:3000/api/employees/performance
- What-If Simulation: http://localhost:3000/api/whatif (POST)

---

## 📁 Project Structure

```
/app/
├── server.js                 # Main Node.js/Express server
├── package.json             # Node.js dependencies
├── .env                     # Environment configuration
├── routes/                  # API route handlers
│   ├── stores.js
│   ├── dashboard.js
│   ├── employees.js
│   ├── whatif.js
│   └── kpi.js
├── src/                     # Services and utilities
│   ├── db.js               # MySQL database connection
│   └── predictor.js        # ML prediction service (stub)
├── public/                  # Frontend files
│   ├── index.html          # Homepage
│   ├── dashboard.html      # Executive dashboard
│   ├── map.html            # Store location map
│   ├── workforce.html      # Employee productivity
│   ├── whatif.html         # Scenario simulator
│   ├── css/
│   │   └── style.css       # Custom styles
│   └── js/
│       └── common.js       # Shared JavaScript utilities
└── sql/
    └── retail_dss.sql      # Database schema and data
```

---

## 🗄️ Database Information

- **Database**: retail_dss
- **Type**: MySQL (MariaDB)
- **User**: retail_user
- **Password**: retail_pass
- **Host**: 127.0.0.1:3306

### Database Tables:
1. **stores** - Store master data (5 stores in İzmir)
2. **employees** - Employee data (100 employees)
3. **sales_monthly** - Monthly sales metrics
4. **hr_monthly** - Monthly HR metrics
5. **market_factors_monthly** - Market data
6. **whatif_scenarios** - What-If simulation results
7. **model_predictions** - ML prediction results
8. **Views**: vw_employee_performance, vw_store_monthly_kpi

---

## 🎯 Key Features

### 1. Executive Dashboard
- **KPIs**: Total revenue, profit, traffic, average basket
- **Trends**: 6-month revenue and profit trends
- **Charts**: Store comparison, traffic analysis
- **Top Performers**: Ranked store performance

### 2. Interactive Store Map
- **Leaflet maps** showing all 5 store locations in İzmir
- **Clickable markers** with store details
- **Store list** sidebar with quick navigation
- **Real-time data** integration

### 3. Workforce Productivity Analysis
- **Employee performance** rankings
- **Efficiency metrics**: Revenue per employee, productivity ratios
- **Performance categories**:
  - ⭐ Yıldız Personel (Star Performer) - 6x+ efficiency
  - ✓ Verimli (Efficient) - 4-6x efficiency
  - ⚠ Geliştirilmeli (Needs Improvement) - <4x efficiency
- **Store-level** workforce comparison
- **Filterable** by store and performance status

### 4. What-If Scenario Simulator
- **Interactive map** for location selection
- **Parameter inputs**:
  - Rent cost
  - Expected customer traffic
  - Staff count
  - Average wage
  - Competition index
  - Online sales share
- **Predictions**:
  - Revenue forecast
  - Profit projection
  - Profit margin
  - Risk assessment (Low/Medium/High)
  - Performance classification (A/B/C-Tier)
  - Staff recommendations
  - Action recommendations
- **Scenario history** tracking

### 5. Advanced Analytics
- **Monthly KPI tracking** across all stores
- **Store performance comparison**
- **Revenue and profit trends**
- **Customer traffic analysis**
- **Labor cost optimization**
- **Marketing spend effectiveness**

---

## 📈 Sample Data

### Stores (5 locations in İzmir):
1. Alsancak Şube (TR-35-001)
2. Bornova AVM (TR-35-002)
3. Karşıyaka Çarşı (TR-35-003)
4. Buca Hub (TR-35-004)
5. Balçova Marina (TR-35-005)

### Data Coverage:
- **Sales Data**: Last 6 months (June - November 2025)
- **HR Data**: Last 6 months with staff metrics
- **Employees**: 100 sales consultants across 5 stores
- **Revenue Range**: ₺1.5M - ₺4.1M per store per month
- **Total Monthly Revenue**: ₺12.75M (November 2025)
- **Total Monthly Profit**: ₺4.67M (November 2025)

---

## 🚀 Technology Stack

### Backend:
- **Runtime**: Node.js
- **Framework**: Express.js
- **Database**: MySQL/MariaDB
- **ORM**: mysql2 with promise support
- **APIs**: RESTful JSON APIs

### Frontend:
- **HTML5, CSS3, JavaScript (ES6+)**
- **UI Framework**: Bootstrap 5
- **Charts**: Chart.js
- **Maps**: Leaflet
- **Icons**: Bootstrap Icons

### Utilities:
- **CORS**: Enabled for cross-origin requests
- **Body Parser**: JSON and URL-encoded support
- **Environment**: dotenv for configuration

---

## 🔧 Management Commands

### Start/Stop Services:
```bash
# Check status
supervisorctl status

# Restart Node.js server
supervisorctl restart nodejs

# View logs
tail -f /var/log/supervisor/nodejs.out.log
tail -f /var/log/supervisor/nodejs.err.log
```

### Database Management:
```bash
# Connect to MySQL
mysql -u retail_user -pretail_pass retail_dss

# View tables
mysql -u retail_user -pretail_pass retail_dss -e "SHOW TABLES;"

# Query data
mysql -u retail_user -pretail_pass retail_dss -e "SELECT * FROM stores;"
```

### Check MySQL Status:
```bash
ps aux | grep mysqld
```

---

## 🎨 User Interface Highlights

- **Modern gradient design** with primary blue and purple colors
- **Responsive layout** works on desktop and mobile
- **Interactive elements** with hover effects and animations
- **Intuitive navigation** with clear menu structure
- **Data visualization** with professional charts
- **Real-time updates** via API calls
- **Loading indicators** for better UX
- **Toast notifications** for user feedback

---

## 🔐 Security Notes

- Database user has restricted permissions (only retail_dss database)
- API endpoints return structured JSON responses
- Input validation on What-If simulator
- CORS configured for secure cross-origin requests
- Environment variables for sensitive configuration

---

## 📊 Business Value

This system enables CEOs to:

1. **Monitor Performance**: Track all stores in real-time
2. **Optimize Workforce**: Identify top performers and areas for improvement
3. **Plan Expansion**: Simulate new locations before investing
4. **Analyze Trends**: Understand revenue, profit, and traffic patterns
5. **Make Decisions**: Data-driven insights for strategic planning
6. **Reduce Risk**: Assess profitability and risks before opening new stores
7. **Increase Efficiency**: Optimize staffing levels and costs

---

## 🎓 How to Use

### For Quick Overview:
1. Open **Homepage** (http://localhost:3000)
2. View quick stats showing total stores, employees, revenue, and profit

### For Detailed Analysis:
1. Go to **Dashboard** for comprehensive KPIs and charts
2. Check **Store Map** to visualize geographic distribution
3. Review **Workforce Productivity** for employee performance

### For Strategic Planning:
1. Open **What-If Simulator**
2. Click on map to select new location
3. Enter parameters (rent, traffic, staff, etc.)
4. Click "Simülasyonu Çalıştır" to get predictions
5. Review revenue, profit, risk, and recommendations
6. Save scenarios for comparison

---

## 📞 System Health Check

Run this command to verify everything is working:
```bash
curl http://localhost:3000/api/health
```

Expected response:
```json
{"status":"ok","message":"Server is running"}
```

---

## 🎉 Success Indicators

✅ Node.js server running on port 3000
✅ MySQL database connected and populated
✅ 5 stores with complete data
✅ 100 employees with performance metrics
✅ 6 months of sales and HR data
✅ All web pages accessible
✅ All API endpoints responding
✅ Interactive maps working
✅ Charts rendering correctly
✅ What-If simulator functional

---

## 📝 Notes

- The ML prediction model is currently a **demo/stub** implementation
- Predictions are based on simple calculations, not actual machine learning
- Can be replaced with real ML models (ONNX, TensorFlow.js, or Python backend)
- Database is pre-populated with realistic sample data
- System is designed for easy expansion and customization

---

## 🌟 Next Steps (Future Enhancements)

1. Integrate real machine learning models for predictions
2. Add user authentication and role-based access
3. Implement advanced filtering and search
4. Add export functionality (PDF, Excel reports)
5. Create mobile-responsive dashboard
6. Add real-time notifications
7. Integrate with external data sources (weather, demographics)
8. Add multi-language support
9. Implement advanced analytics (cohort analysis, forecasting)
10. Add data import/export tools

---

**System Status**: ✅ FULLY OPERATIONAL

**Deployment Date**: December 23, 2025

**Version**: 1.0.0

---

Enjoy your Location-Based Profitability Prediction and Workforce Productivity System! 🚀

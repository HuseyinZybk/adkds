# Retail DSS - Deployment Structure

## Directory Structure for Emergent Deployment

```
/app/
├── backend/              # Backend Node.js application
│   ├── server.js        # Main server file
│   ├── package.json     # Backend dependencies
│   ├── .env            # Backend environment variables
│   ├── routes/         # API route handlers
│   │   ├── stores.js
│   │   ├── dashboard.js
│   │   ├── employees.js
│   │   ├── whatif.js
│   │   └── kpi.js
│   └── src/            # Backend services
│       ├── db.js       # Database connection
│       └── predictor.js # ML prediction service
├── frontend/            # Frontend static files
│   ├── package.json    # Frontend config (minimal)
│   └── public/         # Static HTML/CSS/JS files
│       ├── index.html
│       ├── dashboard.html
│       ├── map.html
│       ├── workforce.html
│       ├── whatif.html
│       ├── css/
│       └── js/
└── sql/                 # Database schema (reference)
```

## Key Changes for Deployment

### 1. Backend Structure
- Moved all backend code to `/app/backend/`
- Environment variables now at `/app/backend/.env`
- Updated paths in `server.js` to reference `../frontend/public`

### 2. Frontend Structure  
- Moved static files to `/app/frontend/public/`
- Created minimal `package.json` for frontend
- No build step required (pure static files)

### 3. Server Configuration
- Dual port setup: 3000 (main) + 8001 (API)
- Static file serving from `../frontend/public`
- CORS enabled for all origins
- Request logging enabled

## Environment Variables

### Backend (.env location: /app/backend/.env)
```
DB_HOST=127.0.0.1
DB_PORT=3306
DB_USER=retail_user
DB_PASSWORD=retail_pass
DB_NAME=retail_dss
PORT=3000
NODE_ENV=production
```

## Deployment Process

1. **Build Phase**: 
   - Backend: `cd backend && yarn install`
   - Frontend: No build needed (static files)

2. **Run Phase**:
   - Start: `cd backend && node server.js`
   - Serves frontend from `../frontend/public`
   - APIs on ports 3000 and 8001

3. **Health Check**:
   - GET `/api/health`
   - Should return: `{"status":"ok",...}`

## Database Notes

**Current Setup**: MySQL (MariaDB)
- Database: retail_dss  
- User: retail_user
- Tables: stores, employees, sales_monthly, hr_monthly, etc.

**For MongoDB Migration** (if needed):
- Update `/app/backend/src/db.js`
- Change mysql2 to mongodb connection
- Update all route queries to MongoDB syntax

## API Endpoints

- `GET /api/health` - Health check
- `GET /api/stores` - Get all stores
- `GET /api/stores/:id` - Get store details
- `GET /api/dashboard/summary` - Dashboard data
- `GET /api/employees/performance` - Employee metrics
- `POST /api/whatif` - What-if simulation
- `GET /api/kpi/monthly` - Monthly KPIs

## Ports

- **3000**: Full application (frontend + APIs)
- **8001**: API only (for Emergent preview proxy)

Both ports must be accessible for proper deployment.

## Troubleshooting

### Issue: Backend .env not found
**Solution**: Ensure file exists at `/app/backend/.env`

### Issue: Static files not loading
**Solution**: Verify path `../frontend/public` in server.js

### Issue: Database connection fails  
**Solution**: Check environment variables in `/app/backend/.env`

## Production Deployment

The application is structured to work with Emergent's deployment system:
- ✅ Backend at `/app/backend/`
- ✅ Backend .env at `/app/backend/.env`
- ✅ Frontend at `/app/frontend/public/`
- ✅ Dual port configuration (3000 + 8001)
- ✅ Static file serving configured
- ✅ CORS enabled for cloud environment

const express = require('express');
const router = express.Router();
const db = require('../src/db');

/**
 * GET /api/kpi/monthly
 * Get monthly KPI view for all stores
 */
router.get('/monthly', async (req, res) => {
  try {
    const storeId = req.query.store_id;
    const ym = req.query.ym;
    
    let query = 'SELECT * FROM vw_store_monthly_kpi WHERE 1=1';
    let params = [];
    
    if (storeId) {
      query += ' AND store_id = ?';
      params.push(storeId);
    }
    
    if (ym) {
      query += ' AND ym = ?';
      params.push(ym);
    }
    
    query += ' ORDER BY ym DESC, store_id';
    
    const [kpis] = await db.query(query, params);
    
    res.json({ success: true, data: kpis });
  } catch (error) {
    console.error('Error fetching KPI data:', error);
    res.status(500).json({ success: false, error: error.message });
  }
});

/**
 * GET /api/kpi/comparison
 * Compare stores performance
 */
router.get('/comparison', async (req, res) => {
  try {
    const [data] = await db.query(`
      SELECT 
        store_name,
        city,
        AVG(net_sales) as avg_revenue,
        AVG(net_profit) as avg_profit,
        AVG(revenue_per_staff) as avg_revenue_per_staff,
        AVG(profit_per_staff) as avg_profit_per_staff,
        AVG(customer_traffic) as avg_traffic
      FROM vw_store_monthly_kpi
      WHERE ym >= DATE_FORMAT(DATE_SUB(NOW(), INTERVAL 3 MONTH), '%Y-%m')
      GROUP BY store_id, store_name, city
      ORDER BY avg_profit DESC
    `);
    
    res.json({ success: true, data });
  } catch (error) {
    console.error('Error fetching comparison data:', error);
    res.status(500).json({ success: false, error: error.message });
  }
});

module.exports = router;

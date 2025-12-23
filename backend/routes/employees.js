const express = require('express');
const router = express.Router();
const db = require('../src/db');

/**
 * GET /api/employees/performance
 * Get employee performance data
 */
router.get('/performance', async (req, res) => {
  try {
    const storeId = req.query.store_id;
    
    let query = 'SELECT * FROM vw_employee_performance';
    let params = [];
    
    if (storeId) {
      query += ' WHERE store_id = ?';
      params.push(storeId);
    }
    
    query += ' ORDER BY verimlilik_orani DESC';
    
    const [employees] = await db.query(query, params);
    
    // Get performance summary
    const [summary] = await db.query(`
      SELECT 
        COUNT(*) as total_employees,
        SUM(salary) as total_salary,
        SUM(revenue_generated) as total_revenue,
        ROUND(AVG(revenue_generated / salary), 2) as avg_efficiency,
        SUM(CASE WHEN revenue_generated / salary >= 6 THEN 1 ELSE 0 END) as star_count,
        SUM(CASE WHEN revenue_generated / salary >= 4 AND revenue_generated / salary < 6 THEN 1 ELSE 0 END) as efficient_count,
        SUM(CASE WHEN revenue_generated / salary < 4 THEN 1 ELSE 0 END) as needs_improvement_count
      FROM employees
      ${storeId ? 'WHERE store_id = ?' : ''}
    `, storeId ? [storeId] : []);
    
    res.json({
      success: true,
      data: {
        employees,
        summary: summary[0]
      }
    });
  } catch (error) {
    console.error('Error fetching employee performance:', error);
    res.status(500).json({ success: false, error: error.message });
  }
});

/**
 * GET /api/employees/by-store
 * Get employees grouped by store
 */
router.get('/by-store', async (req, res) => {
  try {
    const [data] = await db.query(`
      SELECT 
        s.store_id,
        s.store_name,
        COUNT(e.employee_id) as employee_count,
        SUM(e.salary) as total_salary,
        SUM(e.revenue_generated) as total_revenue,
        ROUND(SUM(e.revenue_generated) / SUM(e.salary), 2) as store_efficiency
      FROM stores s
      LEFT JOIN employees e ON s.store_id = e.store_id
      WHERE s.status = 'active'
      GROUP BY s.store_id, s.store_name
      ORDER BY store_efficiency DESC
    `);
    
    res.json({ success: true, data });
  } catch (error) {
    console.error('Error fetching employees by store:', error);
    res.status(500).json({ success: false, error: error.message });
  }
});

module.exports = router;

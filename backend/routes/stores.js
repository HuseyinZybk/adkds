const express = require('express');
const router = express.Router();
const db = require('../src/db');

/**
 * GET /api/stores
 * Get all stores
 */
router.get('/', async (req, res) => {
  try {
    const [stores] = await db.query(
      'SELECT * FROM stores WHERE status = "active" ORDER BY store_id'
    );
    res.json({ success: true, data: stores });
  } catch (error) {
    console.error('Error fetching stores:', error);
    res.status(500).json({ success: false, error: error.message });
  }
});

/**
 * GET /api/stores/:id
 * Get store details with metrics
 */
router.get('/:id', async (req, res) => {
  try {
    const storeId = req.params.id;
    
    // Get store basic info
    const [stores] = await db.query(
      'SELECT * FROM stores WHERE store_id = ?',
      [storeId]
    );
    
    if (stores.length === 0) {
      return res.status(404).json({ success: false, error: 'Store not found' });
    }
    
    const store = stores[0];
    
    // Get latest metrics
    const [sales] = await db.query(
      'SELECT * FROM sales_monthly WHERE store_id = ? ORDER BY ym DESC LIMIT 6',
      [storeId]
    );
    
    const [hr] = await db.query(
      'SELECT * FROM hr_monthly WHERE store_id = ? ORDER BY ym DESC LIMIT 6',
      [storeId]
    );
    
    const [employees] = await db.query(
      'SELECT COUNT(*) as count, SUM(salary) as total_salary, SUM(revenue_generated) as total_revenue FROM employees WHERE store_id = ?',
      [storeId]
    );
    
    res.json({
      success: true,
      data: {
        store,
        sales,
        hr,
        employee_summary: employees[0]
      }
    });
  } catch (error) {
    console.error('Error fetching store details:', error);
    res.status(500).json({ success: false, error: error.message });
  }
});

module.exports = router;

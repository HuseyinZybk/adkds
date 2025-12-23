const express = require('express');
const router = express.Router();
const db = require('../src/db');

/**
 * GET /api/dashboard/summary
 * Get dashboard KPIs and summary statistics
 */
router.get('/summary', async (req, res) => {
  try {
    // ADIM 1: REFERANS TARİHİ BULMA
    // Veritabanındaki en son verinin tarihini (ym) çekiyoruz.
    // Böylece NOW() yerine bu tarihi baz alacağız.
    const [latestDateResult] = await db.query(
      'SELECT MAX(ym) as last_ym FROM sales_monthly'
    );
    
    // Eğer veritabanı boşsa hata patlamaması için kontrol
    const lastYm = latestDateResult[0]?.last_ym; 
    
    // Veri yoksa boş dönüş yap
    if (!lastYm) {
        return res.json({ 
            success: true, 
            data: { summary: {}, trends: [], top_stores: [], store_performance: [] } 
        });
    }

    // --- Total stores ve employees (Bunlar tarihten bağımsız) ---
    const [storeCount] = await db.query(
      'SELECT COUNT(*) as count FROM stores WHERE status = "active"'
    );
    
    const [employeeCount] = await db.query(
      'SELECT COUNT(*) as count FROM employees'
    );
    
    // --- Latest month sales summary ---
    // (Burası zaten MAX(ym) kullandığı için mantığı doğruydu, sadece lastYm değişkenini kullandık)
    const [salesSummary] = await db.query(`
      SELECT 
        SUM(net_sales) as total_revenue,
        SUM(net_profit) as total_profit,
        SUM(customer_traffic) as total_traffic,
        SUM(transactions) as total_transactions,
        AVG(avg_basket) as avg_basket,
        AVG(online_share) as avg_online_share
      FROM sales_monthly sm
      WHERE sm.ym = ?
    `, [lastYm]);
    
    // --- Monthly trends (last 6 months) ---
    // DEĞİŞİKLİK: NOW() yerine veritabanından gelen lastYm tarihini kullanıyoruz.
    // '2024-12' formatını tarihe çevirmek için STR_TO_DATE kullandık.
    const [trends] = await db.query(`
      SELECT 
        ym,
        SUM(net_sales) as revenue,
        SUM(net_profit) as profit,
        SUM(customer_traffic) as traffic
      FROM sales_monthly
      WHERE ym >= DATE_FORMAT(DATE_SUB(STR_TO_DATE(CONCAT(?, '-01'), '%Y-%m-%d'), INTERVAL 6 MONTH), '%Y-%m')
      GROUP BY ym
      ORDER BY ym
    `, [lastYm]);
    
    // --- Top performing stores (last 3 months) ---
    // DEĞİŞİKLİK: NOW() yerine lastYm kullanıldı.
    const [topStores] = await db.query(`
      SELECT 
        s.store_id,
        s.store_name,
        s.city,
        SUM(sm.net_sales) as total_revenue,
        SUM(sm.net_profit) as total_profit,
        ROUND(SUM(sm.net_profit) / SUM(sm.net_sales) * 100, 2) as profit_margin
      FROM stores s
      JOIN sales_monthly sm ON s.store_id = sm.store_id
      WHERE sm.ym >= DATE_FORMAT(DATE_SUB(STR_TO_DATE(CONCAT(?, '-01'), '%Y-%m-%d'), INTERVAL 3 MONTH), '%Y-%m')
      GROUP BY s.store_id, s.store_name, s.city
      ORDER BY total_profit DESC
      LIMIT 5
    `, [lastYm]);
    
    // --- Store performance comparison (last 3 months) ---
    // DEĞİŞİKLİK: NOW() yerine lastYm kullanıldı.
    const [storePerformance] = await db.query(`
      SELECT 
        s.store_name,
        SUM(sm.net_sales) as revenue,
        SUM(sm.net_profit) as profit
      FROM stores s
      JOIN sales_monthly sm ON s.store_id = sm.store_id
      WHERE sm.ym >= DATE_FORMAT(DATE_SUB(STR_TO_DATE(CONCAT(?, '-01'), '%Y-%m-%d'), INTERVAL 3 MONTH), '%Y-%m')
      GROUP BY s.store_id, s.store_name
      ORDER BY s.store_id
    `, [lastYm]);
    
    res.json({
      success: true,
      data: {
        summary: {
          total_stores: storeCount[0].count,
          total_employees: employeeCount[0].count,
          ...salesSummary[0]
        },
        trends,
        top_stores: topStores,
        store_performance: storePerformance
      }
    });
  } catch (error) {
    console.error('Error fetching dashboard data:', error);
    res.status(500).json({ success: false, error: error.message });
  }
});

module.exports = router;
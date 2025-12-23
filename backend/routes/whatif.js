const express = require('express');
const router = express.Router();
const db = require('../src/db');
const predictor = require('../src/predictor');

/**
 * POST /api/whatif
 * Run What-If scenario simulation
 */
router.post('/', async (req, res) => {
  try {
    const {
      scenario_name,
      lat,
      lng,
      rent_cost,
      expected_traffic,
      staff_count,
      avg_wage,
      competition_index,
      online_share
    } = req.body;
    
    // Validate required fields
    if (!lat || !lng) {
      return res.status(400).json({
        success: false,
        error: 'Latitude and longitude are required'
      });
    }
    
    // Run prediction
    const prediction = await predictor.predictProfitability({
      lat: parseFloat(lat),
      lng: parseFloat(lng),
      rent_cost: parseFloat(rent_cost) || 50000,
      expected_traffic: parseInt(expected_traffic) || 5000,
      staff_count: parseInt(staff_count) || 10,
      avg_wage: parseFloat(avg_wage) || 28000,
      competition_index: parseFloat(competition_index) || 0.5,
      online_share: parseFloat(online_share) || 0.20
    });
    
    // Save scenario to database
    const currentYm = new Date().toISOString().slice(0, 7);
    
    const [result] = await db.query(`
      INSERT INTO whatif_scenarios (
        scenario_name,
        lat,
        lng,
        ym_target,
        rent_cost,
        expected_traffic,
        avg_wage,
        staff_count,
        online_share,
        competition_index,
        predicted_revenue,
        predicted_profit,
        risk_label,
        risk_score,
        cluster_label,
        recommended_staff,
        action_recommendation
      ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
    `, [
      scenario_name || 'Unnamed Scenario',
      lat,
      lng,
      currentYm,
      rent_cost || 50000,
      expected_traffic || 5000,
      avg_wage || 28000,
      staff_count || 10,
      online_share || 0.20,
      competition_index || 0.5,
      prediction.predicted_revenue,
      prediction.predicted_profit,
      prediction.risk_label,
      prediction.risk_score,
      prediction.cluster_label,
      prediction.recommended_staff,
      prediction.action_recommendation
    ]);
    
    res.json({
      success: true,
      data: {
        scenario_id: result.insertId,
        ...prediction
      }
    });
  } catch (error) {
    console.error('Error running What-If scenario:', error);
    res.status(500).json({ success: false, error: error.message });
  }
});

/**
 * GET /api/whatif/history
 * Get saved What-If scenarios
 */
router.get('/history', async (req, res) => {
  try {
    const [scenarios] = await db.query(`
      SELECT * FROM whatif_scenarios
      ORDER BY created_at DESC
      LIMIT 20
    `);
    
    res.json({ success: true, data: scenarios });
  } catch (error) {
    console.error('Error fetching What-If history:', error);
    res.status(500).json({ success: false, error: error.message });
  }
});

module.exports = router;

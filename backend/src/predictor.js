/**
 * Predictor Service - ML Prediction Stub
 * This provides demo predictions for profitability and risk assessment
 * Can be replaced with real ML models later
 */

class PredictorService {
  /**
   * Predict profitability for a new location
   * @param {Object} params - Location parameters
   * @returns {Object} Prediction results
   */
  async predictProfitability(params) {
    const {
      lat,
      lng,
      rent_cost = 50000,
      expected_traffic = 5000,
      staff_count = 10,
      avg_wage = 28000,
      competition_index = 0.5,
      online_share = 0.20
    } = params;

    // Demo calculation - Revenue estimation
    const baseRevenue = expected_traffic * 180; // avg basket ~180 TL
    const locationFactor = 1 + (Math.random() * 0.4 - 0.2); // +/- 20% variance
    const competitionFactor = 1 - (competition_index * 0.3); // competition reduces revenue
    const predictedRevenue = baseRevenue * locationFactor * competitionFactor;

    // Cost calculation
    const laborCost = staff_count * avg_wage;
    const totalCost = rent_cost + laborCost + (predictedRevenue * 0.35); // 35% COGS
    const predictedProfit = predictedRevenue - totalCost;

    // Risk assessment
    const profitMargin = (predictedProfit / predictedRevenue) * 100;
    let riskLabel = 'Medium';
    let riskScore = 0.5;
    
    if (profitMargin > 15) {
      riskLabel = 'Low';
      riskScore = 0.3;
    } else if (profitMargin < 5) {
      riskLabel = 'High';
      riskScore = 0.8;
    }

    // Cluster classification (simplified)
    let clusterLabel = 'B-Tier';
    if (predictedRevenue > 1200000 && profitMargin > 12) {
      clusterLabel = 'A-Tier (High Performer)';
    } else if (predictedRevenue < 700000 || profitMargin < 5) {
      clusterLabel = 'C-Tier (Needs Attention)';
    }

    // Staff recommendation
    const optimalStaffCount = Math.ceil(predictedRevenue / 120000); // 120k per staff
    const recommendedStaff = Math.max(5, optimalStaffCount);

    // Action recommendation (Turkish)
    let actionRecommendation = '';
    if (profitMargin > 15) {
      actionRecommendation = '✅ Yüksek derecede önerilen lokasyon. Güçlü kârlılık potansiyeli var.';
    } else if (profitMargin > 8) {
      actionRecommendation = '⚠️ Orta seviye lokasyon. Maliyetleri optimize etmeyi veya trafiği artırmayı düşünün.';
    } else {
      actionRecommendation = '❌ Yüksek riskli lokasyon. Önemli iyileştirmeler olmadan önerilmez.';
    }

    return {
      predicted_revenue: Math.round(predictedRevenue),
      predicted_profit: Math.round(predictedProfit),
      profit_margin: Math.round(profitMargin * 100) / 100,
      risk_label: riskLabel,
      risk_score: Math.round(riskScore * 100) / 100,
      cluster_label: clusterLabel,
      recommended_staff: recommendedStaff,
      expected_revenue_per_staff: Math.round(predictedRevenue / recommendedStaff),
      action_recommendation: actionRecommendation
    };
  }

  /**
   * Classify store performance
   */
  classifyStore(revenue, profit) {
    const profitMargin = (profit / revenue) * 100;
    
    if (revenue > 1000000 && profitMargin > 12) {
      return 'A-Tier (High Performer)';
    } else if (revenue > 600000 && profitMargin > 8) {
      return 'B-Tier (Average)';
    } else {
      return 'C-Tier (Needs Attention)';
    }
  }

  /**
   * Calculate risk score
   */
  calculateRiskScore(params) {
    let riskScore = 0.5; // baseline
    
    if (params.profit_margin < 5) riskScore += 0.3;
    if (params.competition_index > 0.7) riskScore += 0.2;
    if (params.turnover_rate > 20) riskScore += 0.15;
    if (params.rent_cost > params.revenue * 0.15) riskScore += 0.15;
    
    return Math.min(1.0, Math.max(0.1, riskScore));
  }
}

module.exports = new PredictorService();

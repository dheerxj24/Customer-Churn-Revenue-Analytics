-- ============================================
-- 04_revenue_analysis.sql
-- ============================================

-- Revenue at risk by contract type
SELECT
  Contract,
  ROUND(SUM(CASE WHEN Churn = TRUE THEN MonthlyCharges ELSE 0 END), 2) AS revenue_at_risk
FROM `customer_analytics.telco_churn`
GROUP BY Contract
ORDER BY revenue_at_risk DESC;

-- Revenue at risk by internet service
SELECT
  InternetService,
  ROUND(SUM(CASE WHEN Churn = TRUE THEN MonthlyCharges ELSE 0 END), 2) AS revenue_at_risk
FROM `customer_analytics.telco_churn`
GROUP BY InternetService
ORDER BY revenue_at_risk DESC;

-- Revenue distribution (churned vs retained)
SELECT
  Churn,
  COUNT(*) AS customers,
  ROUND(SUM(MonthlyCharges), 2) AS total_monthly_revenue,
  ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_revenue
FROM `customer_analytics.telco_churn`
GROUP BY Churn;

-- High-value customers who churned (top 10% by TotalCharges)
WITH ranked AS (
  SELECT *,
    NTILE(10) OVER (ORDER BY SAFE_CAST(TotalCharges AS FLOAT64) DESC) AS decile
  FROM `customer_analytics.telco_churn`
)
SELECT COUNT(*) AS high_value_churned
FROM ranked
WHERE decile = 1 AND Churn = TRUE;

-- Revenue lost by tenure bucket
SELECT
  CASE
    WHEN tenure BETWEEN 0 AND 6 THEN '0-6 months'
    WHEN tenure BETWEEN 7 AND 12 THEN '6-12 months'
    WHEN tenure BETWEEN 13 AND 24 THEN '12-24 months'
    WHEN tenure BETWEEN 25 AND 48 THEN '24-48 months'
    ELSE '48-72 months'
  END AS tenure_bucket,
  ROUND(SUM(CASE WHEN Churn = TRUE THEN MonthlyCharges ELSE 0 END), 2) AS revenue_at_risk
FROM `customer_analytics.telco_churn`
GROUP BY tenure_bucket
ORDER BY MIN(tenure);
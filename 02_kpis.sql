-- ============================================
-- 02_kpis.sql
-- ============================================

-- Overall churn rate
SELECT
  COUNT(*) AS total_customers,
  COUNTIF(Churn = TRUE) AS churned_customers,
  ROUND(COUNTIF(Churn = TRUE) * 100.0 / COUNT(*), 2) AS churn_rate_pct
FROM `customer_analytics.telco_churn`;

-- Revenue at risk (monthly recurring revenue lost from churned customers)
SELECT
  ROUND(SUM(CASE WHEN Churn = TRUE THEN MonthlyCharges ELSE 0 END), 2) AS monthly_revenue_at_risk
FROM `customer_analytics.telco_churn`;

-- Average customer lifetime (tenure) split by churn status
SELECT
  Churn,
  ROUND(AVG(tenure), 2) AS avg_tenure_months
FROM `customer_analytics.telco_churn`
GROUP BY Churn;

-- Average monthly revenue per customer
SELECT
  ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_revenue
FROM `customer_analytics.telco_churn`;

-- Total lifetime value lost (sum of TotalCharges for churned customers)
SELECT
  ROUND(SUM(CASE WHEN Churn = TRUE THEN SAFE_CAST(TotalCharges AS FLOAT64) ELSE 0 END), 2) AS total_ltv_lost
FROM `customer_analytics.telco_churn`;
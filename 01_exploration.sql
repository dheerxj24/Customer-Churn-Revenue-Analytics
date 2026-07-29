-- ============================================
-- 01_exploration.sql
-- ============================================

-- Row count
SELECT COUNT(*) AS total_customers
FROM `customer_analytics.telco_churn`;

-- Column-level sanity check
SELECT DISTINCT Contract FROM `customer_analytics.telco_churn`;
SELECT DISTINCT InternetService FROM `customer_analytics.telco_churn`;
SELECT DISTINCT PaymentMethod FROM `customer_analytics.telco_churn`;
SELECT DISTINCT Churn FROM `customer_analytics.telco_churn`;

-- Check for nulls / blanks in TotalCharges (common issue in this dataset)
SELECT COUNT(*) AS blank_total_charges
FROM `customer_analytics.telco_churn`
WHERE TRIM(TotalCharges) = '';

-- Basic stats
SELECT
  MIN(tenure) AS min_tenure,
  MAX(tenure) AS max_tenure,
  ROUND(AVG(tenure), 2) AS avg_tenure,
  ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_charges
FROM `customer_analytics.telco_churn`;
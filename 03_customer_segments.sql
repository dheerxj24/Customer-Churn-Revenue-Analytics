-- ============================================
-- 03_customer_segments.sql
-- ============================================

-- Churn by contract type
SELECT
  Contract,
  COUNT(*) AS total_customers,
  COUNTIF(Churn = TRUE) AS churned,
  ROUND(COUNTIF(Churn = TRUE) * 100.0 / COUNT(*), 2) AS churn_rate_pct
FROM `customer_analytics.telco_churn`
GROUP BY Contract
ORDER BY churn_rate_pct DESC;

-- Churn by internet service type
SELECT
  InternetService,
  COUNT(*) AS total_customers,
  COUNTIF(Churn = TRUE) AS churned,
  ROUND(COUNTIF(Churn = TRUE) * 100.0 / COUNT(*), 2) AS churn_rate_pct
FROM `customer_analytics.telco_churn`
GROUP BY InternetService
ORDER BY churn_rate_pct DESC;

-- Churn by payment method
SELECT
  PaymentMethod,
  COUNT(*) AS total_customers,
  COUNTIF(Churn = TRUE) AS churned,
  ROUND(COUNTIF(Churn = TRUE) * 100.0 / COUNT(*), 2) AS churn_rate_pct
FROM `customer_analytics.telco_churn`
GROUP BY PaymentMethod
ORDER BY churn_rate_pct DESC;

-- Churn by senior citizen status
SELECT
  CASE WHEN SeniorCitizen = 1 THEN 'Senior' ELSE 'Non-Senior' END AS senior_status,
  COUNT(*) AS total_customers,
  COUNTIF(Churn = TRUE) AS churned,
  ROUND(COUNTIF(Churn = TRUE) * 100.0 / COUNT(*), 2) AS churn_rate_pct
FROM `customer_analytics.telco_churn`
GROUP BY senior_status;

-- Churn by gender
SELECT
  gender,
  COUNT(*) AS total_customers,
  COUNTIF(Churn = TRUE) AS churned,
  ROUND(COUNTIF(Churn = TRUE) * 100.0 / COUNT(*), 2) AS churn_rate_pct
FROM `customer_analytics.telco_churn`
GROUP BY gender;

-- Churn by dependents
SELECT
  Dependents,
  COUNT(*) AS total_customers,
  ROUND(COUNTIF(Churn = TRUE) * 100.0 / COUNT(*), 2) AS churn_rate_pct
FROM `customer_analytics.telco_churn`
GROUP BY Dependents;

-- Churn by partner status
SELECT
  Partner,
  COUNT(*) AS total_customers,
  ROUND(COUNTIF(Churn = TRUE) * 100.0 / COUNT(*), 2) AS churn_rate_pct
FROM `customer_analytics.telco_churn`
GROUP BY Partner;

-- Churn by paperless billing
SELECT
  PaperlessBilling,
  COUNT(*) AS total_customers,
  ROUND(COUNTIF(Churn = TRUE) * 100.0 / COUNT(*), 2) AS churn_rate_pct
FROM `customer_analytics.telco_churn`
GROUP BY PaperlessBilling;

-- Top churn combination: Contract + InternetService + PaymentMethod
SELECT
  Contract,
  InternetService,
  PaymentMethod,
  COUNT(*) AS total_customers,
  COUNTIF(Churn = TRUE) AS churned,
  ROUND(COUNTIF(Churn = TRUE) * 100.0 / COUNT(*), 2) AS churn_rate_pct
FROM `customer_analytics.telco_churn`
GROUP BY Contract, InternetService, PaymentMethod
HAVING COUNT(*) >= 20
ORDER BY churn_rate_pct DESC
LIMIT 10;

-- Tenure bucket cohort analysis
SELECT
  CASE
    WHEN tenure BETWEEN 0 AND 6 THEN '0-6 months'
    WHEN tenure BETWEEN 7 AND 12 THEN '6-12 months'
    WHEN tenure BETWEEN 13 AND 24 THEN '12-24 months'
    WHEN tenure BETWEEN 25 AND 48 THEN '24-48 months'
    ELSE '48-72 months'
  END AS tenure_bucket,
  COUNT(*) AS total_customers,
  COUNTIF(Churn = TRUE) AS churned,
  ROUND(COUNTIF(Churn = TRUE) * 100.0 / COUNT(*), 2) AS churn_rate_pct
FROM `customer_analytics.telco_churn`
GROUP BY tenure_bucket
ORDER BY MIN(tenure);
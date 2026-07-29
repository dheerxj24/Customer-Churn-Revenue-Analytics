-- ============================================
-- 05_views.sql
-- All 16 reusable BigQuery views (feed Power BI + Tableau)
-- ============================================

-- 1. Contract-wise churn
CREATE OR REPLACE VIEW `customer_analytics.contract_churn_view` AS
SELECT
  Contract,
  COUNT(*) AS total_customers,
  COUNTIF(Churn = TRUE) AS churned,
  ROUND(COUNTIF(Churn = TRUE) * 100.0 / COUNT(*), 2) AS churn_rate_pct
FROM `customer_analytics.telco_churn`
GROUP BY Contract;

-- 2. Internet service churn
CREATE OR REPLACE VIEW `customer_analytics.internet_service_churn_view` AS
SELECT
  InternetService,
  COUNT(*) AS total_customers,
  COUNTIF(Churn = TRUE) AS churned,
  ROUND(COUNTIF(Churn = TRUE) * 100.0 / COUNT(*), 2) AS churn_rate_pct
FROM `customer_analytics.telco_churn`
GROUP BY InternetService;

-- 3. Payment method churn
CREATE OR REPLACE VIEW `customer_analytics.payment_method_view` AS
SELECT
  PaymentMethod,
  COUNT(*) AS total_customers,
  COUNTIF(Churn = TRUE) AS churned,
  ROUND(COUNTIF(Churn = TRUE) * 100.0 / COUNT(*), 2) AS churn_rate_pct
FROM `customer_analytics.telco_churn`
GROUP BY PaymentMethod;

-- 4. Senior citizen churn
CREATE OR REPLACE VIEW `customer_analytics.senior_citizen_view` AS
SELECT
  CASE WHEN SeniorCitizen = 1 THEN 'Senior' ELSE 'Non-Senior' END AS senior_status,
  COUNT(*) AS total_customers,
  COUNTIF(Churn = TRUE) AS churned,
  ROUND(COUNTIF(Churn = TRUE) * 100.0 / COUNT(*), 2) AS churn_rate_pct
FROM `customer_analytics.telco_churn`
GROUP BY senior_status;

-- 5. Gender churn
CREATE OR REPLACE VIEW `customer_analytics.gender_churn_view` AS
SELECT
  gender,
  COUNT(*) AS total_customers,
  COUNTIF(Churn = TRUE) AS churned,
  ROUND(COUNTIF(Churn = TRUE) * 100.0 / COUNT(*), 2) AS churn_rate_pct
FROM `customer_analytics.telco_churn`
GROUP BY gender;

-- 6. Dependents churn
CREATE OR REPLACE VIEW `customer_analytics.dependents_churn_view` AS
SELECT
  Dependents,
  COUNT(*) AS total_customers,
  ROUND(COUNTIF(Churn = TRUE) * 100.0 / COUNT(*), 2) AS churn_rate_pct
FROM `customer_analytics.telco_churn`
GROUP BY Dependents;

-- 7. Partner churn
CREATE OR REPLACE VIEW `customer_analytics.partner_churn_view` AS
SELECT
  Partner,
  COUNT(*) AS total_customers,
  ROUND(COUNTIF(Churn = TRUE) * 100.0 / COUNT(*), 2) AS churn_rate_pct
FROM `customer_analytics.telco_churn`
GROUP BY Partner;

-- 8. Paperless billing churn
CREATE OR REPLACE VIEW `customer_analytics.paperless_billing_view` AS
SELECT
  PaperlessBilling,
  COUNT(*) AS total_customers,
  ROUND(COUNTIF(Churn = TRUE) * 100.0 / COUNT(*), 2) AS churn_rate_pct
FROM `customer_analytics.telco_churn`
GROUP BY PaperlessBilling;

-- 9. Top churn combination
CREATE OR REPLACE VIEW `customer_analytics.top_churn_combo_view` AS
SELECT
  Contract,
  InternetService,
  PaymentMethod,
  COUNT(*) AS total_customers,
  COUNTIF(Churn = TRUE) AS churned,
  ROUND(COUNTIF(Churn = TRUE) * 100.0 / COUNT(*), 2) AS churn_rate_pct
FROM `customer_analytics.telco_churn`
GROUP BY Contract, InternetService, PaymentMethod
HAVING COUNT(*) >= 20;

-- 10. Tenure cohort
CREATE OR REPLACE VIEW `customer_analytics.tenure_cohort_view` AS
SELECT
  CASE
    WHEN tenure BETWEEN 0 AND 6 THEN '0-6 months'
    WHEN tenure BETWEEN 7 AND 12 THEN '6-12 months'
    WHEN tenure BETWEEN 13 AND 24 THEN '12-24 months'
    WHEN tenure BETWEEN 25 AND 48 THEN '24-48 months'
    ELSE '48-72 months'
  END AS tenure_bucket,
  MIN(tenure) AS bucket_min_tenure,
  COUNT(*) AS total_customers,
  COUNTIF(Churn = TRUE) AS churned,
  ROUND(COUNTIF(Churn = TRUE) * 100.0 / COUNT(*), 2) AS churn_rate_pct
FROM `customer_analytics.telco_churn`
GROUP BY tenure_bucket;

-- 11. Revenue by contract
CREATE OR REPLACE VIEW `customer_analytics.revenue_contract_view` AS
SELECT
  Contract,
  ROUND(SUM(CASE WHEN Churn = TRUE THEN MonthlyCharges ELSE 0 END), 2) AS revenue_at_risk
FROM `customer_analytics.telco_churn`
GROUP BY Contract;

-- 12. Revenue by internet service
CREATE OR REPLACE VIEW `customer_analytics.revenue_internet_view` AS
SELECT
  InternetService,
  ROUND(SUM(CASE WHEN Churn = TRUE THEN MonthlyCharges ELSE 0 END), 2) AS revenue_at_risk
FROM `customer_analytics.telco_churn`
GROUP BY InternetService;

-- 13. Revenue distribution (churned vs retained)
CREATE OR REPLACE VIEW `customer_analytics.revenue_distribution_view` AS
SELECT
  Churn,
  COUNT(*) AS customers,
  ROUND(SUM(MonthlyCharges), 2) AS total_monthly_revenue,
  ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_revenue
FROM `customer_analytics.telco_churn`
GROUP BY Churn;

-- 14. Revenue by tenure bucket
CREATE OR REPLACE VIEW `customer_analytics.revenue_tenure_view` AS
SELECT
  CASE
    WHEN tenure BETWEEN 0 AND 6 THEN '0-6 months'
    WHEN tenure BETWEEN 7 AND 12 THEN '6-12 months'
    WHEN tenure BETWEEN 13 AND 24 THEN '12-24 months'
    WHEN tenure BETWEEN 25 AND 48 THEN '24-48 months'
    ELSE '48-72 months'
  END AS tenure_bucket,
  MIN(tenure) AS bucket_min_tenure,
  ROUND(SUM(CASE WHEN Churn = TRUE THEN MonthlyCharges ELSE 0 END), 2) AS revenue_at_risk
FROM `customer_analytics.telco_churn`
GROUP BY tenure_bucket;

-- 15. Master churn summary (row-level, for Power BI/Tableau)
CREATE OR REPLACE VIEW `customer_analytics.churn_summary_view` AS
SELECT
  customerID,
  gender,
  SeniorCitizen,
  Partner,
  Dependents,
  tenure,
  CASE
    WHEN tenure BETWEEN 0 AND 6 THEN '0-6 months'
    WHEN tenure BETWEEN 7 AND 12 THEN '6-12 months'
    WHEN tenure BETWEEN 13 AND 24 THEN '12-24 months'
    WHEN tenure BETWEEN 25 AND 48 THEN '24-48 months'
    ELSE '48-72 months'
  END AS tenure_bucket,
  Contract,
  InternetService,
  PaymentMethod,
  PaperlessBilling,
  MonthlyCharges,
  SAFE_CAST(TotalCharges AS FLOAT64) AS TotalCharges,
  Churn
FROM `customer_analytics.telco_churn`;

-- 16. KPI summary (single row, for dashboard cards)
CREATE OR REPLACE VIEW `customer_analytics.kpi_summary_view` AS
SELECT
  COUNT(*) AS total_customers,
  COUNTIF(Churn = TRUE) AS churned_customers,
  ROUND(COUNTIF(Churn = TRUE) * 100.0 / COUNT(*), 2) AS churn_rate_pct,
  ROUND(SUM(CASE WHEN Churn = TRUE THEN MonthlyCharges ELSE 0 END), 2) AS monthly_revenue_at_risk,
  ROUND(AVG(tenure), 2) AS avg_tenure,
  ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_revenue,
  ROUND(SUM(CASE WHEN Churn = TRUE THEN SAFE_CAST(TotalCharges AS FLOAT64) ELSE 0 END), 2) AS total_ltv_lost
FROM `customer_analytics.telco_churn`;
# Customer Churn & Revenue Analytics Platform

**BigQuery · SQL · Python · Power BI · Tableau · Machine Learning**

An end-to-end data analytics project analyzing customer churn for a telecom company, built to mirror a real analyst workflow — from raw data to executive-ready insights.

![Power BI Dashboard](dashboard_screenshots/powerbi_overview.png)

## Overview

This project analyzes customer churn using telecom customer data to identify churn drivers, quantify revenue at risk, segment customers, and deliver interactive dashboards for business decision-making.

**Business questions this project answers:**
- What is the overall churn rate, and how much revenue is at risk?
- Which customer segments are most likely to churn?
- Does contract type, payment method, or tenure affect churn?
- Which features best predict churn, and how can it be reduced?

## Dataset

- **Source:** [IBM Telco Customer Churn Dataset](https://www.kaggle.com/datasets/blastchar/telco-customer-churn) (Kaggle)
- **Size:** 7,043 customers, 21 features
- **Target variable:** `Churn` (Yes/No)

## Tech Stack

| Tool | Purpose |
|---|---|
| **BigQuery** | Data warehouse |
| **SQL** | KPI analysis, segmentation, reusable views |
| **Python (Pandas)** | Data cleaning & manipulation |
| **Python (Seaborn/Matplotlib)** | Exploratory data analysis |
| **Power BI** | Interactive executive dashboard |
| **Tableau** | Cross-platform dashboard |
| **Scikit-learn** | Churn prediction |

## Architecture

```
Raw CSV
  ↓
Python Cleaning
  ↓
BigQuery (Data Warehouse)
  ↓
SQL Views (KPIs, Segments, Revenue)
  ↓
Python EDA & Modeling
  ↓
Power BI  +  Tableau
  ↓
Business Recommendations
```

## Key Results

- **Overall churn rate: 26.5%** (1,869 of 7,043 customers)
- **Revenue at risk: $139.13K/month** (~$2.86M in cumulative lifetime value)
- **Month-to-month contracts churn ~4x more** than one/two-year contracts
- **Fiber optic** internet users and **electronic check** payers show the highest churn
- **New customers are highest-risk** — churn peaks at ~52% in the first 6 months, then steadily declines
- A Logistic Regression model (ROC-AUC: 0.84) confirms billing amount, tenure, and contract type as the strongest churn predictors

Full narrative in [`presentation/executive_summary.md`](presentation/executive_summary.md).

## Project Workflow

### 1. SQL / BigQuery
Raw data loaded into BigQuery, explored, and transformed into 16 reusable views covering KPIs, segment-level churn, revenue analysis, and cohort analysis. These views serve as the single source of truth for both dashboards.
→ [`sql/`](sql/)

Query result snapshots for key checks (blank value handling, summary stats, high-value churn) are in [`dashboard_screenshots/`](dashboard_screenshots/).

### 2. Python EDA & Analysis
Data cleaning (handling blank `TotalCharges`), missing value/duplicate checks, distribution analysis, correlation heatmap, and tenure-based cohort analysis — split across dedicated notebooks.
→ [`python/01_cleaning.ipynb`](python/01_cleaning.ipynb) · [`02_eda.ipynb`](python/02_eda.ipynb) · [`03_cohort_analysis.ipynb`](python/03_cohort_analysis.ipynb)

### 3. Power BI Dashboard
Executive dashboard with KPI cards, segment breakdown charts, and interactive slicers (Contract, Gender, Internet Service, Senior Citizen).
→ [`powerbi/churn_dashboard.pbix`](powerbi/churn_dashboard.pbix) | [Overview](dashboard_screenshots/powerbi_overview.png) · [Segment Analysis](dashboard_screenshots/powerbi_segment_analysis.png)

### 4. Tableau Dashboard
Same analysis rebuilt in Tableau to demonstrate cross-platform BI proficiency, with cross-filtering enabled between charts.
→ [`tableau/churn_dashboard.twbx`](tableau/churn_dashboard.twbx) | [Screenshot](dashboard_screenshots/tableau_dashboard.png)

### 5. Machine Learning (Bonus)
Logistic Regression and Random Forest models trained to predict churn, compared on accuracy, precision, recall, and ROC-AUC. Feature importance analysis identifies the top churn drivers.
→ [`python/04_churn_prediction.ipynb`](python/04_churn_prediction.ipynb)

| Model | Accuracy | ROC-AUC |
|---|---|---|
| Logistic Regression | 79.8% | 0.840 |
| Random Forest | 79.5% | 0.825 |

Top predictors: `TotalCharges`, `MonthlyCharges`, `tenure`, `Contract` type, and presence of `OnlineSecurity`/`TechSupport` add-ons.

## Business Recommendations

1. **Incentivize contract upgrades** — target month-to-month customers with discounts for annual commitments
2. **Strengthen early-lifecycle engagement** — the first 6 months are the highest-churn window; proactive onboarding and check-ins could meaningfully reduce this
3. **Bundle retention services** — Online Security and Tech Support correlate with lower churn; offer these as retention incentives, especially to fiber optic and electronic-check customers

## Repository Structure

```
Customer-Churn-Revenue-Analytics/
│
├── data/
│   ├── raw/
│   │   └── WA_Fn-UseC_-Telco-Customer-Churn.csv
│   └── cleaned/
│       └── churn_summary_cleaned.csv
│
├── sql/
│   ├── 01_exploration.sql
│   ├── 02_kpis.sql
│   ├── 03_customer_segments.sql
│   ├── 04_revenue_analysis.sql
│   └── 05_views.sql
│
├── python/
│   ├── 01_cleaning.ipynb
│   ├── 02_eda.ipynb
│   ├── 03_cohort_analysis.ipynb
│   └── 04_churn_prediction.ipynb
│
├── powerbi/
│   └── churn_dashboard.pbix
│
├── tableau/
│   └── churn_dashboard.twbx
│
├── dashboard_screenshots/
│   ├── powerbi_overview.png
│   ├── powerbi_segment_analysis.png
│   ├── tableau_dashboard.png
│   ├── high_value_churn.png
│   ├── blank_total_charges.png
│   ├── basic_stats.png
│   └── overall_churn_rate.png
│
├── presentation/
│   └── executive_summary.md
│
└── README.md
```

## Future Work

- Deploy the churn prediction model as a scored batch pipeline for proactive retention targeting
- A/B test retention interventions (contract discounts, service bundles) and measure impact
- Extend cohort analysis to track churn by acquisition channel, if available
- Automate the ETL pipeline for live data refresh
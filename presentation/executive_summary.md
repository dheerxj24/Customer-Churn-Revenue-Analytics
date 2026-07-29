# Customer Churn & Revenue Risk Analysis — Executive Summary

Customer churn currently stands at **26.5%**, with **1,869 of 7,043 customers** having left the service. This churn represents an estimated **$139.13K in monthly recurring revenue at risk**, with a cumulative lifetime value loss of **$2.86M**.

Churn is heavily concentrated among **month-to-month contract customers**, who churn at more than **4x the rate** of one-year or two-year contract holders. **Fiber optic internet users** also show elevated churn compared to DSL or no-internet customers, and **electronic check** is the highest-risk payment method. New customers are the most vulnerable segment — churn peaks at **~52% within the first 6 months** of tenure and steadily declines as customers stay longer, indicating that early-lifecycle retention is the highest-leverage intervention point.

A predictive model (Logistic Regression, ROC-AUC 0.84) confirms these patterns statistically: billing amount, tenure, and contract type are the strongest predictors of churn, and customers lacking add-on services like Online Security or Tech Support are more likely to leave — suggesting these services could serve as retention levers.

**Recommendation:** Prioritize incentivizing month-to-month customers toward annual contracts, strengthen onboarding and engagement in the first 6 months of the customer lifecycle, and bundle security/support add-ons as a retention tool — particularly for fiber optic and electronic-check segments.

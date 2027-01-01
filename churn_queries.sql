-- =====================================================================
-- Customer Churn & Retention Analysis — Analytical SQL Queries
-- Author: Poojari Venkatesh
-- Dataset: Customer_Data (2,000 customer records, 15 columns)
-- =====================================================================

-- Q1: Executive Churn Summary & Monthly Revenue at Risk
SELECT
    COUNT(*)                                                                AS total_customers,
    SUM(Churn_Flag)                                                         AS churned_customers,
    ROUND(100.0 * SUM(Churn_Flag) / COUNT(*), 2)                            AS churn_rate_pct,
    ROUND(SUM(Monthly_Charges), 2)                                          AS total_mrr,
    ROUND(SUM(CASE WHEN Churn_Flag = 1 THEN Monthly_Charges ELSE 0 END), 2) AS mrr_at_risk
FROM customer_churn_data;

-- Q2: Churn Rate & MRR Lost by Contract Type
SELECT
    Contract_Type,
    COUNT(*)                                                                AS customers,
    SUM(Churn_Flag)                                                         AS churned,
    ROUND(100.0 * AVG(Churn_Flag), 2)                                       AS churn_rate_pct,
    ROUND(AVG(Monthly_Charges), 2)                                          AS avg_monthly_charge,
    ROUND(SUM(CASE WHEN Churn_Flag = 1 THEN Monthly_Charges ELSE 0 END), 2) AS mrr_lost
FROM customer_churn_data
GROUP BY Contract_Type
ORDER BY churn_rate_pct DESC;

-- Q3: Cohort Retention Analysis by Tenure Band
SELECT
    Tenure_Band,
    COUNT(*)                               AS customers,
    SUM(Churn_Flag)                        AS churned,
    ROUND(100.0 * AVG(Churn_Flag), 2)      AS churn_rate_pct,
    ROUND(100.0 * (1 - AVG(Churn_Flag)), 2) AS retention_rate_pct,
    ROUND(AVG(Tenure_Months), 1)           AS avg_tenure_months
FROM customer_churn_data
GROUP BY Tenure_Band
ORDER BY avg_tenure_months;

-- Q4: High-Risk Segments (Contract + Payment Method with 25+ Customers)
WITH segment_churn AS (
    SELECT
        Contract_Type,
        Payment_Method,
        COUNT(*)                          AS customers,
        ROUND(100.0 * AVG(Churn_Flag), 2) AS churn_rate_pct,
        ROUND(SUM(CASE WHEN Churn_Flag = 1 THEN Monthly_Charges ELSE 0 END), 2) AS mrr_lost
    FROM customer_churn_data
    GROUP BY Contract_Type, Payment_Method
    HAVING COUNT(*) >= 25
)
SELECT *, RANK() OVER (ORDER BY churn_rate_pct DESC) AS risk_rank
FROM segment_churn
ORDER BY risk_rank;

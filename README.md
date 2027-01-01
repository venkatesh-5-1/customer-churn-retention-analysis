# Customer Churn & Retention Analytics (2,000 Customers)

**Author:** Poojari Venkatesh  
**Tech Stack:** Microsoft Excel · SQL (CTEs & Window Functions) · Python (Pandas, Matplotlib, Seaborn)

## Project Overview
A business-focused **Customer Churn & Retention** portfolio project analyzing **2,000 telecom/SaaS customer records (15 columns)** to identify *who* is leaving, *why* they leave, how much **Monthly Recurring Revenue (MRR)** is at risk, and concrete retention actions.

## Key Business KPIs
- **Total Customers:** 2,000
- **Churned Customers:** 793 (**39.6%** overall churn rate)
- **Monthly Revenue at Risk (MRR):** $53,154.65 (out of $128,956.53 total MRR)
- **Average Customer Tenure:** 28.5 months
- **Average Monthly Charge (ARPU):** $64.48

## Repository Contents
| File | Description |
| :--- | :--- |
| `Customer_Churn_Retention_Dashboard.xlsx` | 3-tab workbook: `Dashboard`, `Recommendations`, and `Customer_Data` (2,000 rows) |
| `churn_queries.sql` | 4 analytical SQL queries using CTEs, conditional aggregations, and `RANK() OVER()` |
| `churn_eda.py` | Reproducible Python script generating churn rate & cohort heatmap visuals |
| `README.md` | Project overview, KPIs, and strategic recommendations |

## Strategic Recommendations
1. **Convert Month-to-Month contracts:** Offer annual discounts to reduce the highest-churn contract segment.
2. **Strengthen 0–12 month onboarding:** Early-tenure customers show the steepest churn risk.
3. **Escalate at Ticket #3:** Trigger proactive account outreach once a customer raises 3+ support tickets.
4. **Promote Auto-Pay:** Incentivize switching from Electronic Check to automatic Bank Transfer/Credit Card.

## Note on Data
Simulated portfolio dataset modeled on realistic telecom/SaaS customer churn drivers to demonstrate retention analytics, revenue-at-risk modeling, and executive storytelling.

# Telco Customer Churn — Executive Case Study (Part 1)

**[View Interactive Dashboard on Tableau Public](https://public.tableau.com/views/Book2_17977663460010/db_churn?:language=en-US&publish=yes&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link)**

![Telco Customer Churn Dashboard](assets/dashboard_preview.png)

## Executive Summary
An analysis of **7,043** telco customer accounts identified **1,869** churned customers (**5,174** retained), representing **~$2.86M** in cumulative lost revenue. Churn is heavily concentrated among month-to-month contracts, fiber optic internet subscribers, electronic check payers, and customers in their first year.

## Key Findings
- **Contracts:** Month-to-month plans drive the majority of churn volume, far ahead of one-year and two-year contracts.
- **Service & Billing:** Fiber optic internet and electronic check payments account for the largest shares of customer drop-off.
- **Tenure Cliff & Revenue Share:** Churn volume peaks in **Year 1** and drops across **Year 2–Year 6**, while longer-tenured accounts represent higher cumulative billing per customer—making share-of-lost-revenue analysis (`SUM(...) OVER ()`) essential alongside headcount.

## Recommendations
1. **Promote longer commitments:** Offer targeted renewal incentives to transition month-to-month users onto annual contracts.
2. **Strengthen Year 1 onboarding:** Focus early-lifecycle support and expectation-setting on new customers and fiber optic users.
3. **Encourage autopay:** Guide electronic check users toward recurring card or bank-transfer billing.

## Data & Methodology Notes
- **Dataset Source:** Public [Telco Customer Churn dataset on Kaggle](https://www.kaggle.com/datasets/blastchar/telco-customer-churn) (`WA_Fn-UseC_-Telco-Customer-Churn.csv`, originally provided by IBM Sample Data Sets).
- **Source Table:** BigQuery `expanded-future-511221-k9.Telco.Customer_churn` (aligned with the Telco churn dataset).
- **Tenure Alignment:** Built-in Tableau bins created an extra 7th bar due to interval boundaries on `tenure = 72`. Both the Tableau `db_churn` chart and BigQuery queries use explicit yearly cohorts (`Year 1` through `Year 6`, with an `invalid` guard for unexpected values).
- **Lost Revenue Metric:** Cumulative `TotalCharges` summed across churned accounts (`churn = true`), with revenue share calculated via `SUM(...) OVER ()`.

## Series Continuation (Part 2)
This repository covers the retrospective diagnosis across **7,043** accounts (**1,869** churned / **~$2.86M** cumulative lost revenue; **5,174** retained).

To operationalize those findings on the active base, continue in **[Telco Churn Risk & Retention Action Plan](https://github.com/Santan144/Telco-Churn-Risk---Retention-Action-Plan)**, which scores the **5,174** retained customers into risk tiers, quantifies **$729,442.80** in annualized revenue at risk, and packages the retention playbook and Tableau Public dashboard.

## Repository Structure
```text
├── README.md
├── assets/
│   └── dashboard_preview.png
└── sql/
    ├── 01_kpis.sql
    ├── 02_drivers.sql
    ├── 03_tenure_cohorts.sql
    └── 04_revenue_share.sql

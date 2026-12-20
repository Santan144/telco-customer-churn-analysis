-- Purpose: Share of total lost churn revenue by yearly tenure cohort
-- Source:  expanded-future-511221-k9.Telco.Customer_churn
-- Notes:   Uses SUM(...) OVER () to divide each cohort's lost revenue by the
--          grand total without collapsing rows. NULLIF guards against divide-by-zero.

WITH tenure_bin as
(select churn, totalcharges, tenure,
CASE WHEN tenure <= 12 THEN 'Year 1'
 WHEN tenure <= 24 THEN 'Year 2'
 WHEN tenure <= 36 THEN 'Year 3'
 WHEN tenure <= 48 THEN 'Year 4'
 WHEN tenure <= 60 THEN 'Year 5'
 WHEN tenure <= 72 THEN 'Year 6'
 else 'Year 7'
 END AS years_of_tenure
from `expanded-future-511221-k9.Telco.Customer_churn`)
, tenure_summary AS (
    SELECT
        years_of_tenure,
        ROUND(SUM(CASE WHEN churn = true THEN TotalCharges END), 2) AS lost_churn_revenue
    FROM tenure_bin
    GROUP BY years_of_tenure)

SELECT
    years_of_tenure,
    lost_churn_revenue,
    ROUND(
        100.0 * lost_churn_revenue / NULLIF(SUM(lost_churn_revenue) OVER (), 0),
        2
    ) AS pct_of_total_lost_revenue
FROM tenure_summary
ORDER BY years_of_tenure;







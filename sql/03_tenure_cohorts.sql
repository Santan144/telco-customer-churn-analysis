-- Purpose: Yearly tenure cohort breakdown to measure the early-lifecycle churn cliff
-- Source:  expanded-future-511221-k9.Telco.Customer_churn
-- Notes:   Buckets tenure (months) into Year 1 – Year 6 cohorts; ELSE 'invalid'
--          flags any unexpected out-of-range values.

WITH tenure_bin as
(select churn, totalcharges, tenure,
CASE WHEN tenure <= 12 THEN 'Year 1'
 WHEN tenure <= 24 THEN 'Year 2'
 WHEN tenure <= 36 THEN 'Year 3'
 WHEN tenure <= 48 THEN 'Year 4'
 WHEN tenure <= 60 THEN 'Year 5'
 WHEN tenure <= 72 THEN 'Year 6'
 else 'invalid'
 END AS years_of_tenure
from `expanded-future-511221-k9.Telco.Customer_churn`)

select years_of_tenure,COUNTIf(churn = true) as churn_count,
count(*) as total_count,
round(COUNTIf(churn = true)/count(*)*100,2) as churn_rate,
ROUND(SUM(case when churn = true then TotalCharges END),2) as lost_churn_revenue
from tenure_bin
group by years_of_tenure
order by years_of_tenure

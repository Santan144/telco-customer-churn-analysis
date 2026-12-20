-- Purpose: Churn volume, churn rate, and lost revenue by key business drivers (InternetService, contract & PaymentMethod)
-- Source:  expanded-future-511221-k9.Telco.Customer_churn
-- Notes:   Includes total_count for group-size context alongside churn_count.
--          CASE WHEN isolates TotalCharges for churned accounts only.


select InternetService,
COUNTIf(churn = true) as churn_count,
count(*) as total_count,
round(COUNTIf(churn = true)/count(*)*100,2) as churn_rate,
ROUND(SUM(case when churn = true then TotalCharges END),2) as lost_churn_revenue
from `expanded-future-511221-k9.Telco.Customer_churn`
group by (InternetService)
order by churn_count desc;


select Contract,
COUNTIf(churn = true) as churn_count,
count(*) as total_count,
round(COUNTIf(churn = true)/count(*)*100,2) as churn_rate,
ROUND(SUM(case when churn = true then TotalCharges END),2) as lost_churn_revenue
from `expanded-future-511221-k9.Telco.Customer_churn`
group by (Contract)
order by churn_count desc;


select PaymentMethod,
COUNTIf(churn = true) as churn_count,
count(*) as total_count,
round(COUNTIf(churn = true)/count(*)*100,2) as churn_rate,
ROUND(SUM(case when churn = true then TotalCharges END),2) as lost_churn_revenue
from `expanded-future-511221-k9.Telco.Customer_churn`
group by (PaymentMethod)
order by churn_count desc



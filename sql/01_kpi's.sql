--- Purpose: Headline portfolio KPIs reconciled against the Tableau dashboard
--- Source:  expanded-future-511221-k9.Telco.Customer_churn
--- Output:  7,043 total accounts | 1,869 churned | 5,174 retained | ~$2.86M lost revenue

select distinct count(customerID) as total_accounts, 
COUNTIF(Churn = true) as churned_customers,
COUNTIF(Churn = false) as retained_customers,
ROUND(SUM(case when churn = true then TotalCharges END),2) as lost_churn_revenue
from `expanded-future-511221-k9.Telco.Customer_churn` 


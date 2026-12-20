select distinct count(customerID) as total_accounts, 
COUNTIF(Churn = true) as churned_customers,
COUNTIF(Churn = false) as retained_customers,
ROUND(SUM(case when churn = true then TotalCharges END),2) as lost_churn_revenue
from `expanded-future-511221-k9.Telco.Customer_churn` limit 1000

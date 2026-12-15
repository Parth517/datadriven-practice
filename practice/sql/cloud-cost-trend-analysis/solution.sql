select svc_name , bill_date,amount, amount - LAG(amount) OVER(partition by svc_name order by bill_date)
from cloud_costs

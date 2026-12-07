select YEAR(bill_date),
Sum(amount),
Count(Distinct svc_name)
from cloud_costs
group by YEAR(bill_date)

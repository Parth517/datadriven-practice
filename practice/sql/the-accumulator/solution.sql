select bill_date,
  sum(amount) as daily_spend,
Sum(SUM(amount)) Over(
  order by bill_date
) as cumulative_spend
from cloud_costs
group by bill_date

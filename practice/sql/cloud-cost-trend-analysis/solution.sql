with pre_agg as(
  select svc_name,bill_date,amount,
  Lag(amount) 
  over(
  partition by svc_name
  order by bill_date
  ) as previous 
  from cloud_costs
)

select svc_name,bill_date,amount,
(amount-previous ) as price_change
from pre_agg
order by svc_name,bill_date

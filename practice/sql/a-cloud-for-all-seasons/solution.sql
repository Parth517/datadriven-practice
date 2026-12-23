with jan_agg as(
  select 
    trim(UPPER(provider)) as provider,
    AVG(amount) as amount
  from cloud_costs
  where MONTH(bill_date)=1
  group by trim(UPPER(provider))
),
july_agg as(
  select 
    trim(UPPER(provider)) as provider,
    AVG(amount) as amount
  from cloud_costs
  where MONTH(bill_date)=7
  group by trim(UPPER(provider))
)
select jan_agg.provider,
(july_agg.amount-jan_agg.amount) as amount_change
from jan_agg 
join july_agg  on jan_agg.provider=july_agg.provider

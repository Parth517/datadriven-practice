with pre_agg as(
  select user_id,
  count(*) OVER() as rcds,
  sum(total_amount) as total_spend 
  from transactions
  WHERE transaction_date >= DATEADD(DAY, -90, GETDATE())
  group by user_id
),
agg_data as(
  select user_id,total_spend,rcds,
  ROW_NUMBER()Over(
    order by total_spend desc
  ) as rnk from pre_agg 
)
select user_id,total_spend
from agg_data
where rnk<=(rcds/3)

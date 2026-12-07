WITH pre_agg as(
  select category,SUM(amount) as total from cost_allocs
  where category in('compute', 'storage','network')
  group by category
)
select 
  alloc_id,
  ca.category,
  floor(amount,0) as whole_dollar_amount,
  (amount/total)*100 as  pct_of_category
from cost_allocs ca
join pre_agg  pa on ca.category=pa.category
where ca.category in('compute', 'storage','network')
order by ca.category,alloc_id

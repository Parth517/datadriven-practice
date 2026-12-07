with pre_agg as(
select 
  cc.svc_name,
  cc.region,
  SUM(cc.amount) as amount
from cloud_costs cc
group by region
),
max_region as(
select
  region,
  MAX(amount) as amount
  from pre_agg
)
Select 
  ca.alloc_id,
  ca.team_name,
  ca.svc_name,
  pa.region,
  ca.amount,
  ca.period,
  ca.acct_id,
  ca.category
 from max_region pa
join cost_allocs ca on pa.region=ca.region
order by ca.alloc_id

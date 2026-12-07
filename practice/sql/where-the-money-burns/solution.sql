with svc_amounts as (
  select svc_name,
  Sum(amount)  as group_amt,
  Count(svc_name) as group_records,
  Avg(amount) as grp_avg
  from cloud_costs
  group by svc_name
)
select svc_name
from svc_amounts 
 where grp_avg>(
   Select 
     AVG(amount)
     from cloud_costs
 )
     order by svc_name

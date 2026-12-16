select 
  pd_assign.svc_name,
  count(distinct assignment_id) as assignment_count,
  count(distinct  alert_id) as alert_count
from pod_assignments pd_assign
left join alert_events alrt_events on 
pd_assign.svc_name=alrt_events.svc_name
group by pd_assign.svc_name

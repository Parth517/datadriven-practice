select 
  em.metric_value as metric_value_1,
  em2.metric_value as metric_value_2 
from employee_metrics em
cross join employee_metrics em2 
where (em.metric_value * em2.metric_value)>11.00
and em2.metric_value >em.metric_value
order by metric_value_1,metric_value_2

select  svc_name,
region,
latency,
AVG(latency) Over(
  partition by region
) as avg_region_latency
from svc_health
order by region,svc_name,latency

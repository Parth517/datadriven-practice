select 
  AVG(latency) as mean_latency,
  VAR_POP(latency) as variance_latency,
  STDDEV_POP(latency) as stddev_latency
from api_calls
where status=200

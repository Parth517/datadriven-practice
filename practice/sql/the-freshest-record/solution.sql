with pre_agg as(
select *,
  Row_number()OVER(
  partition by  server_name,message
  order by log_timestamp
) as rnk,
MAX(log_timestamp)OVER() as mx
from server_logs
order by log_timestamp 
)
select log_id,server_name,log_level,
  message,response_time_ms,log_timestamp
from pre_agg
where rnk=1 and datediff(DAY,log_timestamp,mx)<=90

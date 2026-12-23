with pre_data as(
  select 
  built_at::DATE - EXTRACT(DOW FROM built_at)::INT AS week_start,
  IF(status = 'success', 1, 0) AS success_count,
  IF(status = 'failed', 1, 0) AS failed_count,
  IF(status = 'canceled', 1, 0) AS canceled_count
  from ci_builds
   where (built_at)>'2026-01-03 00:00:00'
), combined as(
  
 select week_start,Sum(success_count) Over(
 Partition by week_start) as success_count,
 Sum(failed_count) Over(
 Partition by week_start) as failed_count,
 Sum(canceled_count) Over(
 Partition by week_start) as canceled_count from pre_data 
)
 select week_start,success_count,failed_count,canceled_count from combined
 where NOT (
    success_count = 0
    AND failed_count = 0
    AND canceled_count = 0
)
 group by week_start

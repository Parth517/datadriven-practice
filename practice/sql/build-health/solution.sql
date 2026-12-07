with basic_data as(
  select 
      repo_name,
      SUM(CASE WHEN trim(lower(status))='success' THEN 1 ELSE 0 END) AS success_count,
      SUM(CASE WHEN trim(lower(status))='failed' THEN 1 ELSE 0 END) AS failed_count,
      count(build_id) as total_builds
  from ci_builds
  group by repo_name
  Having (success_count+failed_count)>13
)
select *,
(CAST(success_count AS FLOAT) / total_builds)*100 AS success_rate 
from basic_data

with r_name as 
(
  select 
  repo_name,
  Year(built_at) as built_at,
  AVG(dur_secs)  as avg_duration
from ci_builds
group by repo_name,Year(built_at)
order by avg_duration desc
)
select * from r_name

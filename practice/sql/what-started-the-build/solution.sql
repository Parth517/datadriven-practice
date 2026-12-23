select trigger, 
count(*) total_builds,
Cast (Sum(
  case when trim(lower(status))='success' then 1 else 0 end
)as float)/count(*) AS percentage
from ci_builds
group by trigger

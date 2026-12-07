select repo_name,
Count(*) as success_builds
from ci_builds
where status='success'
group by repo_name
order by success_builds desc

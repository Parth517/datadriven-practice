select 
  trim(lower(author)) as author,
  count(commit_id) as commit_count,
  Count(distinct repo_name) as repo_count
from repo_commits
where message is not null
group by trim(lower(author))
Having commit_count>=24

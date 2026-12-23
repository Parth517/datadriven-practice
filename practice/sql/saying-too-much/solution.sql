with pre_agg as(
SELECT 
  author,
  trim(message) as message,
  LEN(trim(message)) AS char_count,
  AVG(len(trim(message))) OVER() as avg_msg_length
FROM repo_commits
where message is not null and trim(message)<>''
)
select author,
message,
char_count as message_length
from pre_agg
where char_count>avg_msg_length
order by char_count desc

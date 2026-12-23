select 
  Distinct username,
  usrs.user_id,
  Count(session_id) as session_count,
  Max(session_duration_sec) as longest_session_sec
from users usrs
left join user_sessions usrs_session on usrs.user_id=usrs_session.user_id
group by usrs.username

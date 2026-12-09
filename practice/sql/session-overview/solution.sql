select 
  Distinct username,
  usrs.user_id,
  Count(session_id)Over(
  partition by usrs.user_id
) as session_count,
  Max(session_duration_sec) Over(
  partition by usrs.user_id
  ) as longest_session_sec
from users usrs
left join user_sessions usrs_session on usrs.user_id=usrs_session.user_id

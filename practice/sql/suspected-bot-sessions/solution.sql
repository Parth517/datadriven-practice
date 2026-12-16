select 
  session_id,
  user_id,
  session_duration_sec
from user_sessions
where session_duration_sec is not null and session_duration_sec<100
and YEAR(session_start)=2026

select Date(session_start) as session_date,
count(session_id) as total_sessions,
count(distinct user_id) as unique_users
from user_sessions
group by Date(session_start)
order by Date(session_start)

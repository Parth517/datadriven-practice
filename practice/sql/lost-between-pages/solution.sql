with pg_views as(
  select user_id,sum(dur_ms/1000.00 ) as viewing_seconds
  from page_views
  group by user_id
),
usr_sessions as ( 
    select user_id,sum(session_duration_sec) as session_seconds
    from user_sessions
    group by user_id
 )
select 
  us.user_id,
  session_seconds,
  viewing_seconds
from usr_sessions  us 
join pg_views pv on us.user_id=pv.user_id

select 
  username,
  account_status,
  MAX(session_start) as last_login,
  COALESCE(total_amount,0) 
from users usrs
left join user_sessions usrs_sessions on usrs.user_id=usrs_sessions.user_id
left join transactions trns on trns.user_id=usrs.user_id
where account_status='active'
group by usrs.user_id
HAVING last_login < DATEADD(DAY, -90, GETDATE()) or last_login is null

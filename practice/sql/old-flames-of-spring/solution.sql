select user_id,month(session_start) as spring_month from  user_sessions
where month(session_start) in(4,5)
group by user_id,spring_month 
order by user_id,spring_month

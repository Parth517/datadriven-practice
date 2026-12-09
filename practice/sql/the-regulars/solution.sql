with pre_agg as(
  select *,format(session_start,'yyyy_MM') as month from user_sessions
  group by user_id,month
)
select user_id from
pre_agg
group by user_id 
having Count(Distinct month)>=3

with pre_agg as(
  select user_id,count(*) as cnt,count(distinct user_id) as uc  
  from user_sessions
  group by user_id
)
select 
  cnt as session_count,
  sum(uc) as  user_count
from pre_agg
group by cnt

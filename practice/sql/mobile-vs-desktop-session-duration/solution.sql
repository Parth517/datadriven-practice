with pre_agg as (
select user_id,device_type,max(session_duration_sec) as duration from user_sessions us
join devices dv on us.device_id=dv.device_id
where YEAR(session_start)=2025
group by user_id,device_type
)
select user_id,device_type,
Max(
  Case when device_type='mobile' then duration 
  end 
) as longest_mobile,
Max(
  Case when device_type='desktop' then duration 
  end 
) as longest_desktop 
from pre_agg
group by user_id

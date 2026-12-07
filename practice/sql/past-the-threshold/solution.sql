select u.user_id,count(*) from user_sessions us
join users u on us.user_id=u.user_id
group by u.user_id
Having Count(*)>3

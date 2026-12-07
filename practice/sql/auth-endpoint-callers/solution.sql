select u.user_id,u.username,u.email,ac.call_id,ac.endpoint from users u 
join api_calls ac on u.user_id=ac.user_id
where lower(ac.endpoint) like '%auth%'
order by u.user_id,ac.call_id

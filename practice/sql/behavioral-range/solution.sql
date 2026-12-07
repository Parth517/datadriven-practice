select u.user_id,COUNT(Distinct ed.event_type) AS event_count from users u 
left join event_data ed on u.user_id=ed.user_id
group by u.user_id

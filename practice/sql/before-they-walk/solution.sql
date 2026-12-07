select u.user_id,u.username,sum(t.total_amount)
from users u
join transactions t on u.user_id=t.user_id
group by u.user_id
order by sum(t.total_amount) desc limit 10;

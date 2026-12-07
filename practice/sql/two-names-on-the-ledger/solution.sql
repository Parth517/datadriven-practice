select transaction_id,
username,
total_amount,
Sum(total_amount) over(
order by transaction_id
)as running_total
from transactions trns
join users usrs on trns.user_id=usrs.user_id
where trim(lower(usrs.username)) in('alice','aaron42')

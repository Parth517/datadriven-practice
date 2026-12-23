select 
  account_status,
  Count(transaction_id) as transaction_count,
  Count(Distinct usrs.user_id ) as user_count,
  Sum(total_amount) as total_revenue
from users usrs
left join transactions trns on usrs.user_id=trns.user_id
group by account_status
Having transaction_count>49
order by total_revenue desc

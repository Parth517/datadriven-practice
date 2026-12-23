with combined_data as(
  select usrs.username,
   Sum(trns.total_amount) as total_daily_spend,
   Min(trns.transaction_date) as transaction_date
  from users usrs
  join transactions trns on usrs.user_id=trns.user_id
  where transaction_date>='2026-03-01' and transaction_date<='2026-06-01' 
  group by username,transaction_date
),
ranked as(
select username as user,
DENSE_RANK() OVER(
  Partition by transaction_date
  order by total_daily_spend desc
) as rnk,
total_daily_spend,transaction_date
from combined_data 
)
select user as username,total_daily_spend,transaction_date
from ranked 
where rnk=1
order by transaction_date,username

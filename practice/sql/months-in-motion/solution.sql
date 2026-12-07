Select 
  Month(transaction_date) as month,
  count(Distinct user_id) as unique_users,
  count(transaction_id) as total_transactions
from transactions
where total_amount>50
group by Month(transaction_date)

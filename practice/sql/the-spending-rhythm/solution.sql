Select 
  user_id,
  TO_CHAR(transaction_date, 'YYYY-MM') AS month,
  count(*)  as transaction_count
from transactions
group by user_id,month

select 
  user_id,
  product_id,
  total_amount,
  transaction_date,
  Sum(total_amount) over(
    Partition BY user_id
    order by user_id,transaction_date,transaction_id
  )as cumulative_sales
from transactions

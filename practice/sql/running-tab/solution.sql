select 
  user_id,
  transaction_date,
  total_amount,
  Sum(total_amount) OVER(
  Partition by user_id
  order by transaction_date
  Range BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
) as cumulative_spend
 from transactions

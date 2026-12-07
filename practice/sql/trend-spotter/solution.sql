SELECT 
user_id, 
total_amount, 
transaction_date, 
LAG(total_amount) OVER (partition by user_id order by transaction_date asc) as prev_amount
FROM transactions;

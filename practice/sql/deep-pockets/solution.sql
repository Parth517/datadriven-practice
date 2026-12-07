select user_id,Sum(total_amount) as total_revenue from transactions
where transaction_date between '2026-03-01' and '2026-03-31'
group by user_id

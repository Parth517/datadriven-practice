select Count(Distinct u.user_id) as active_users_with_transactions from users u
join transactions t on u.user_id=t.user_id
where account_status='active' 
and transaction_date between '2026-03-31' and '2026-04-30'

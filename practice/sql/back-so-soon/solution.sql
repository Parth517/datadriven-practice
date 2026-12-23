with pre_agg as(
  select user_id,
  transaction_date,
  lag(transaction_date)Over(
    partition by user_id
    order by transaction_date
  ) as previous_purchase from transactions
)
select user_id,previous_purchase as transaction_date
from pre_agg
WHERE DATEDIFF(DAY, previous_purchase , transaction_date) BETWEEN 1 AND 7

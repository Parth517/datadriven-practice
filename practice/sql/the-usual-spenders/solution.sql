with pre_agg as(
select user_id,AVG(total_amount) as per_user_avg
  FROM transactions
 group by user_id
)
select user_id,
case
  when per_user_avg> (SELECT AVG(total_amount) FROM transactions) * 1.05
  THEN 'high'
  when per_user_avg< (SELECT AVG(total_amount) FROM transactions) * 0.95
  THEN 'low'
  ELSE 'medium'
  end as tier
from pre_agg 

-- SELECT
--   Distinct user_id,
--   CASE
--     WHEN AVG(total_amount) OVER (PARTITION BY user_id)
--          > (SELECT AVG(total_amount) FROM transactions) * 1.05
--     THEN 'high'

--     WHEN AVG(total_amount) OVER (PARTITION BY user_id)
--          < (SELECT AVG(total_amount) FROM transactions) * 0.95
--     THEN 'low'

--     ELSE 'medium'
-- END as tier
-- FROM transactions

with pre_agg as(
  select user_id,
  SUM(total_amount) as total_spend,
  dense_rank()Over(
    order by SUM(total_amount) desc
  ) as rnk 
  from transactions trns
  group by user_id
)
select user_id,total_spend from pre_agg
where rnk=3

with pre_agg as (
  select variant,
  user_id,
  sum(value) as total_value,
  dense_rank()
over(
  order by sum(value) desc
) as rnk 
  from ab_results
  where test_name='onboarding_v3'
  group by user_id
  order by total_value desc
)
select rnk,variant,user_id,total_value
 from pre_agg 
 where rnk<=10

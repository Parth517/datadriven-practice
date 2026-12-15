with in_agg as(
  select 'inner_join' as join_type,count(*) as row_count from users usrs
  join ad_impressions ad_imp on usrs.user_id=ad_imp.user_id
),
left_agg as(
  select 'left_join' as join_type,count(*) as row_count from users usrs
  left join ad_impressions ad_imp on usrs.user_id=ad_imp.user_id
),
full_outer_agg as(
  select 'full_outer_join' as join_type,count(*) as row_count from users usrs
  full outer join ad_impressions ad_imp on usrs.user_id=ad_imp.user_id
)
select * from in_agg 
union
select * from left_agg 
union
select * from full_outer_agg 
order by row_count

with agg as(
  select flag_name,owner,enabled,updated ,
  dense_rank() over(
    Partition by flag_name
    order by updated desc
  ) as rnk from feat_flags
)
select  flag_name,owner,enabled,updated as last_changed from agg
where rnk=1
group by flag_name 
order by updated desc

with pre_agg as(
  select 
    date(first_at) as err_date,
   count(err_id)as err_count
  from err_tracks et
  group by err_date
  Having err_count>0
)
select *,lag(err_count) Over(
  order by err_date
) as prev_count,
(err_count-lag(err_count) Over(
  order by err_date
)) as day_over_day_change
 from pre_agg

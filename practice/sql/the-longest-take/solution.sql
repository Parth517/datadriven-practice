-- select content_id,title from content_items
-- where Year(publish_date)=2026
-- group by content_type
-- having max(duration_seconds)
with pre_agg as(
  select content_id,title,content_type,publish_date,
  duration_seconds,
  DENSE_RANK()OVER(
    partition by content_type
    order by duration_seconds desc
  )  as rno
  from  content_items
)
select Distinct content_id,title from pre_agg 
where rno=1 and YEAR(publish_date)=2026 and duration_seconds is not null

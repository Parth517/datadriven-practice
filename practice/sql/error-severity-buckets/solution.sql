with pre_agg as(
  select err_type as err_type,
  count as cnt
  from err_tracks
  where count is not null
)
select err_type,
case 
  when cnt=0 then 'NONE'
  when cnt>0 and cnt<=5 then 'LOW'
  when cnt>5 and cnt<=20 then 'MODERATE'
  when cnt>20and cnt<=50 then 'HIGH'
  else 'CRITICAL'
  end as severity_label
from pre_agg

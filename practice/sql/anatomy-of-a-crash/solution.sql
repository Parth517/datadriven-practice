with pre_agg as(
  select *,
    case 
      When trim(lower(err_type)) like '%memory%' then 'memory'
      When trim(lower(err_type)) like '%timeout%' then 'timeout'
      else 'other'
  end as error_category 
     from err_tracks
)
select error_category ,count(*) as track_count from pre_agg
group by error_category

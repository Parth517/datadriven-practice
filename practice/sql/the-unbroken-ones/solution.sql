select * from content_views
where 
  view_id is not null
and 
  content_id is not null
and 
  user_id is not null
and 
  device_id is not null
and 
  viewed_at is not null
and 
  watch_seconds is not null

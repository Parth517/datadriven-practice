select event_type,count(event_id) from event_data
where trim(lower(tags)) like '%mobile%'
group by event_type

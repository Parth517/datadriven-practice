select 
  Month(event_timestamp) as month,
  count(event_id)
 from event_data
group by month

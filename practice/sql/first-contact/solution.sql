with first_call as(
  select 
    nullif(user_id,'anon') as user_id,
    Floor(latency) as latency,
    RTRIM(TRIM(endpoint), '/') AS endpoint,
    Rank()OVER(
      Partition by user_id,RTRIM(TRIM(endpoint), '/') 
      order by call_time
  )as f_call
  from api_calls
),
call_time as(
  select endpoint,Round(Avg(latency),0) as avg_initial_call_latency
  from first_call 
  where f_call=1
  group by endpoint
  order by avg_initial_call_latency desc
  )

select * from call_time

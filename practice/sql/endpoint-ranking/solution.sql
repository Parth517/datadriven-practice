with pre_agg as (
  select 
    endpoint,
    AVG(Latency) as avg_latency,
    COunt(*) as call_count,
    DENSE_Rank() over(
    order by AVG(Latency) desc
  ) as rnk
  from api_calls
  group by endpoint
)

select * from pre_agg

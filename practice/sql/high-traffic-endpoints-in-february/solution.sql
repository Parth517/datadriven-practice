with pre_agg as (
select call_id from api_calls
where format(call_time,'yyyy-MM')='2026-02'
group by endpoint
having count(endpoint)>=80
)
select COunt(*) as endpoint_count from pre_agg

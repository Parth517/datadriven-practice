with basic_data as(
  select 
    svc_name,
    count(*) as total_alerts,
    SUM(Case 
      when trim(lower(severity))='critical' then 1 else 0 end
      ) as critical_count,
      SUM(Case 
      when trim(lower(severity))='high' then 1 else 0 end
      ) as high_count,
       SUM(Case 
      when trim(lower(ack_by))is null then 1 else 0 end
      ) as unacked_count
      from alert_events
      group by svc_name
  order by total_alerts desc
)
  select *,AVG(total_alerts) as avg_per_status from basic_data 
  group by svc_name
  order by total_alerts desc

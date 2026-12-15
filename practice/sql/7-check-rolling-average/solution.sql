select *,
AVG(latency)OVER(
partition by svc_name
ORDER BY checked
ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
) as rolling_avg
 from svc_health
 order by svc_name,checked

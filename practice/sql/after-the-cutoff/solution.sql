SELECT
    svc_name,
    COUNT(deploy_at) as deploy_count,
    TO_VARCHAR(ROUND(MAX(dur_secs) / 60, 3), 'FM999999999.000') AS max_duration_min
FROM deploy_logs
WHERE env_name = 'production'
  AND MONTH(deploy_at) BETWEEN 4 AND 12
GROUP BY svc_name order by COUNT(deploy_at)desc, max_duration_min desc

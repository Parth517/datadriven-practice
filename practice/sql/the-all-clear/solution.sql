SELECT
    svc_name,
    COUNT(resolved) AS resolved_count,
    SUM(CASE WHEN resolved IS NULL THEN 1 ELSE 0 END) AS unresolved_count
FROM alert_events
GROUP BY svc_name;

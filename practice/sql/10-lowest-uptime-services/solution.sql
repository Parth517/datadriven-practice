WITH service_uptime AS (
    SELECT
        svc_name,
        MIN(uptime) AS min_uptime
    FROM svc_health
    GROUP BY svc_name
),
ranked_services AS (
    SELECT
        svc_name,
        min_uptime,
        RANK() OVER (ORDER BY min_uptime) AS rnk
    FROM service_uptime
)
SELECT
    svc_name,
    min_uptime
FROM ranked_services
WHERE rnk <= 10
ORDER BY min_uptime ASC;

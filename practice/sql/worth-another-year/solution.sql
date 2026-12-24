SELECT
    ad_campaign,

    SUM(
        CASE
            WHEN impression_time >= '2024-01-01'
             AND impression_time < '2026-01-01'
            THEN revenue
        END
    ) AS total_revenue,

    COUNT(
        CASE
            WHEN impression_time >= '2025-01-01'
             AND impression_time < '2026-01-01'
            THEN impression_id
        END
    ) * 1.0
    /
    NULLIF(
        COUNT(
            CASE
                WHEN impression_time >= '2024-01-01'
                 AND impression_time < '2026-01-01'
                THEN impression_id
            END
        ), 0
    ) AS recent_share

FROM ad_impressions
GROUP BY ad_campaign
ORDER BY ad_campaign;

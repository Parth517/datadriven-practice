WITH combined_data AS (
    SELECT svc_name, region, amount
    FROM cloud_costs

    UNION ALL

    SELECT svc_name, region, amount
    FROM cost_allocs
),
ranked_data AS (
    SELECT
        region,
        svc_name,
        amount,
        Row_NUMBER() OVER (
            PARTITION BY region
            ORDER BY amount DESC
        ) AS expensive_rank,
        Row_NUMBER() OVER (
            PARTITION BY region
            ORDER BY amount ASC
        ) AS cheap_rank
    FROM combined_data
)
SELECT
    region,
    MAX(CASE WHEN expensive_rank = 1 THEN svc_name END) AS most_expensive,
    MAX(CASE WHEN cheap_rank = 1 THEN svc_name END) AS cheapest
FROM ranked_data
GROUP BY region;

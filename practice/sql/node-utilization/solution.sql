WITH pre_cost AS (
    SELECT
        LOWER(TRIM(team_name)) AS team,
        region,
        SUM(amount) AS total_amount,
        CAST(FLOOR(AVG(amount)) AS INT) AS avg_alloc_dollars
    FROM cost_allocs
    GROUP BY LOWER(TRIM(team_name)), region
    HAVING SUM(amount) > 0
)
SELECT
    *,
    RANK() OVER (
        PARTITION BY region
        ORDER BY total_amount DESC
    ) AS rnk
FROM pre_cost;

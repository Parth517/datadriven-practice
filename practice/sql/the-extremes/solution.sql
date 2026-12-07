WITH service_spend AS (
    SELECT
        svc_name,
        SUM(amount) AS total_amount
    FROM cloud_costs
    WHERE amount > 0
    GROUP BY svc_name
),
ranked AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            ORDER BY total_amount DESC
        ) AS rn_desc,
        ROW_NUMBER() OVER (
            ORDER BY total_amount ASC
        ) AS rn_asc
    FROM service_spend
)
SELECT
    svc_name,
    total_amount
FROM ranked
WHERE rn_desc <= 3 OR rn_asc <= 3
ORDER BY total_amount;

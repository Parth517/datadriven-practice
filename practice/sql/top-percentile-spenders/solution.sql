WITH pre_agg AS (
    SELECT
        user_id,
        SUM(total_amount) AS total_spend
    FROM transactions
    WHERE transaction_date >= DATEADD(DAY, -90, GETDATE())
    GROUP BY user_id
),
agg_data AS (
    SELECT
        user_id,
        total_spend,
        ROW_NUMBER() OVER (
            ORDER BY total_spend DESC, user_id ASC
        ) AS rnk,
        COUNT(*) OVER() AS total_customers
    FROM pre_agg
)
SELECT user_id, total_spend
FROM agg_data
WHERE rnk <= CEILING(total_customers / 3.0)
ORDER BY total_spend DESC;

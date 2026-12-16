WITH first_purchase AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY user_id
            ORDER BY transaction_id
        ) AS rn
    FROM transactions
)

SELECT
    p.category,
    SUM(fp.total_amount) AS total_sales
FROM first_purchase fp
JOIN products p
    ON fp.product_id = p.product_id
WHERE fp.rn = 1
GROUP BY p.category
ORDER BY total_sales DESC;

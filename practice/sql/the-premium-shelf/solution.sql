SELECT
    p.product_id,
    LOWER(p.product_name) AS product_name,
    SUM(t.total_amount) / SUM(t.quantity) AS avg_unit_price
FROM transactions t
JOIN products p
    ON t.product_id = p.product_id
GROUP BY
    p.product_id,
    LOWER(p.product_name)
HAVING
    SUM(t.total_amount) / SUM(t.quantity) >= 100
ORDER BY
    p.product_id ASC;

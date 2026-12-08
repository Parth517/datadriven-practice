SELECT
    usrs.username,
    SUM(trans.total_amount) AS total_spend
FROM users usrs
JOIN transactions trans
    ON trans.user_id = usrs.user_id
JOIN products prdcts
    ON prdcts.product_id = trans.product_id
WHERE prdcts.rating >= 4
GROUP BY usrs.user_id, usrs.username
HAVING SUM(trans.total_amount) > (
    SELECT MAX(total_amount)
    FROM transactions
)
ORDER BY total_spend DESC;

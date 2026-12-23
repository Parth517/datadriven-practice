SELECT
    COUNT(CASE
        WHEN transaction_date >= DATEADD(DAY, -30, '2026-09-17')
         AND transaction_date < '2026-09-17'
        THEN 1
    END) AS last_30,
    COUNT(CASE
        WHEN transaction_date >= DATEADD(DAY, -180, '2026-09-17')
         AND transaction_date < '2026-09-17'
        THEN 1
    END) AS last_180,
    COUNT(CASE
        WHEN transaction_date < '2026-09-17'
        THEN 1
    END) AS all_time
FROM transactions;

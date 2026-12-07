WITH ranked AS (
    SELECT
        channel,
        FORMAT(sent_at, 'yyyy-MM') AS YearMonth,
        reply_to,
        sent_at,

        ROW_NUMBER() OVER (
            PARTITION BY channel, FORMAT(sent_at, 'yyyy-MM')
            ORDER BY sent_at ASC
        ) AS rn_first,

        ROW_NUMBER() OVER (
            PARTITION BY channel, FORMAT(sent_at, 'yyyy-MM')
            ORDER BY sent_at DESC
        ) AS rn_last

    FROM chat_msgs
    WHERE reply_to IS NOT NULL
)

SELECT
    channel,
    YearMonth,
    MAX(CASE WHEN rn_first = 1 THEN reply_to END) AS first_recipient,
    MAX(CASE WHEN rn_last = 1 THEN reply_to END) AS last_recipient
FROM ranked
GROUP BY channel, YearMonth
ORDER BY channel, YearMonth;

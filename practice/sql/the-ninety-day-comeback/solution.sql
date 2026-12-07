WITH first_session AS (
    SELECT
        user_id,
        MIN(session_start) AS first_session
    FROM user_sessions
    GROUP BY user_id
),
second_session AS (
    SELECT
        user_id,
        MIN(session_start) AS second_session
    FROM user_sessions u
    WHERE session_start > (
        SELECT MIN(session_start)
        FROM user_sessions f
        WHERE f.user_id = u.user_id
    )
    GROUP BY user_id
),
retention AS (
    SELECT
        COUNT(DISTINCT f.user_id) AS retained_users
    FROM first_session f
    JOIN second_session s
        ON f.user_id = s.user_id
    WHERE DATEDIFF(DAY, f.first_session, s.second_session) < 90
)
SELECT
    CAST(r.retained_users AS DECIMAL(10,4))
    / COUNT(DISTINCT f.user_id) AS retention_rate
FROM first_session f
CROSS JOIN retention r
GROUP BY r.retained_users;

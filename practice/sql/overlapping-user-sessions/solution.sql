SELECT
    us.user_id,
    us.session_id AS session_id_1,
    us2.session_id AS session_id_2,
    us.session_start AS session_start_1,
    us2.session_start AS session_start_2
FROM user_sessions us
JOIN user_sessions us2
    ON us.user_id = us2.user_id
    AND us.session_id < us2.session_id
WHERE
    us.session_start < DATEADD(SECOND, us2.session_duration_sec, us2.session_start)
    AND us2.session_start < DATEADD(SECOND, us.session_duration_sec, us.session_start);

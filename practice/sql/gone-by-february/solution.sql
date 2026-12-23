SELECT DISTINCT us.user_id
FROM user_sessions us
WHERE us.session_start BETWEEN 
      TIMESTAMP '2025-11-01 00:00:00'
      AND TIMESTAMP '2026-01-31 23:59:59'
AND NOT EXISTS (
    SELECT 1
    FROM user_sessions feb
    WHERE feb.user_id = us.user_id
      AND MONTH(feb.session_start) = 2
);

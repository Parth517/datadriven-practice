WITH unioned_set AS (
    SELECT endpoint FROM api_calls
    UNION ALL
    SELECT endpoint FROM rate_limits
),
normalized AS (
    SELECT
        CASE
            WHEN TRIM(endpoint) = '/api/v1/auth'
              OR TRIM(endpoint) LIKE '/api/v1/auth/%'
            THEN '/api/v1/auth'
            ELSE RTRIM(TRIM(endpoint), '/')
        END AS endpoint
    FROM unioned_set
)
SELECT DISTINCT endpoint
FROM normalized
WHERE endpoint <> '';

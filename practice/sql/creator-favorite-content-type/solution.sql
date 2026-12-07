WITH content_counts AS (
    SELECT
        creator_id,
        content_type,
        COUNT(*) AS content_count
    FROM content_items
    GROUP BY creator_id, content_type
),
ranked AS (
    SELECT
        creator_id,
        content_type,
        DENSE_RANK() OVER (
            PARTITION BY creator_id
            ORDER BY content_count DESC
        ) AS rnk
    FROM content_counts
)
SELECT
    creator_id,
    content_type
FROM ranked
WHERE rnk = 1;

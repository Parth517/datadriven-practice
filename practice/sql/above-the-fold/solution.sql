select query_id,
CASE
        WHEN clicked_result BETWEEN 1 AND 3 THEN 3
        WHEN clicked_result > 3 THEN 2
        ELSE 1
    END AS score
 from search_queries

WITH monthly_top_10 AS (
    SELECT
        repo_name,
        added,
        MONTH(commit_at) AS month,
        ROW_NUMBER() OVER (
            PARTITION BY MONTH(commit_at)
            ORDER BY added DESC
        ) AS rn
    FROM repo_commits
    WHERE YEAR(commit_at) = 2026
)
SELECT repo_name,count(repo_name) as top10_count
FROM monthly_top_10 
WHERE rn <= 10
group by repo_name
order by top10_count desc
limit 1

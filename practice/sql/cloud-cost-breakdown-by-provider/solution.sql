SELECT
  category,
  LEFT(period, 4) AS yr,
  SUM(amount) AS total_spend,
  SUM(CASE
    WHEN region = 'us-east-1' THEN amount
    ELSE 0
  END) AS us_east_spend,
  COUNT(*) AS entry_count
FROM cost_allocs
WHERE period < '2026-01'
  AND period > '2023-12'
GROUP BY yr, category
ORDER BY total_spend DESC

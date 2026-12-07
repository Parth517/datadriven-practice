with pre_agg as(
  SELECT
      *,
      LAG(status) OVER (
          PARTITION BY trim(lower(author))
          ORDER BY deploy_at
      ) AS previous_status,
      LEAD(status) OVER (
          PARTITION BY trim(lower(author))
          ORDER BY deploy_at
      ) AS next_status
      -- LAG(author) OVER (
      --     PARTITION BY trim(lower(author))
      --     ORDER BY deploy_at
      -- ) AS previous_author,
      -- LEAD(author) OVER (
      --     PARTITION BY trim(lower(author))
      --     ORDER BY deploy_at
      -- ) AS next_author

  FROM deploy_logs
)
  select svc_name,
  count(status) as recovery_count,
  count(distinct author) as engineer_count 
  from pre_agg 
  where trim(lower(status))='success' 
  and trim(lower(previous_status))='rolled_back'
  -- and trim(lower(author))=trim(lower(previous_author))
  and author is not null
  group by svc_name

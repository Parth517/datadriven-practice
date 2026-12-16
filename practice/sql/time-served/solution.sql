with pre_agg as(
select 
  scope,
  issued,
  DATEDIFF(DAY, MIN(issued), MAX(issued)) as days_spread,
  MIN(issued) OVER(
  partition by scope
) AS earliest,
  MAX(issued) OVER(
  partition by scope
  ) AS latest
from api_tokens
where expires is null or expires>=CURRENT_DATE()
group by scope
order by days_spread
)
select scope,days_spread,
SUM(CASE WHEN issued = earliest THEN 1 ELSE 0 END) AS tokens_at_earliest,
SUM(CASE WHEN issued = latest THEN 1 ELSE 0 END) AS tokens_at_latest
from pre_agg
group by scope
order by days_spread desc

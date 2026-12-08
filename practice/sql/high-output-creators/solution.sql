select creator_id,AVG(duration_seconds) as avg_duration from content_items
group by creator_id
Having Sum(duration_seconds)>3600
order by avg_duration desc

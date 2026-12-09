select platform,
Round(CAST(SUM(opened) AS FLOAT) / COUNT(*),2) AS confirmation_rate,
ROUND(
    CAST(SUM(CASE WHEN opened = 0 THEN 1 ELSE 0 END) AS FLOAT)
    / COUNT(*),
    2
) AS ignored_rate
from push_notifs_2fa
where status='delivered' 
group by platform
order by confirmation_rate desc

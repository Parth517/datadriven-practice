with pre_agg as(
  select 
    trim(ad_campaign) as ad_campaign,
    count(*)  as total_impressions,
    Sum(case when clicked=1 THEN 1 else 0 END) as clicked_count,
    Sum(case when clicked=0 THEN 1 else 0 END) as non_clicked_count
  from ad_impressions
  group by trim(ad_campaign)
)

select 
  ad_campaign,
  total_impressions,
  Round((CAST(clicked_count AS FLOAT)/total_impressions)*100,2) as clicked_pct,
  Round((CAST(non_clicked_count AS FLOAT)/total_impressions)*100,2) as non_clicked_pct
from pre_agg 
order by ad_campaign

with basic_query as(
select ad_campaign,Count(*) as impressions,Sum(clicked) as clicks,Sum(revenue) as total_revenue from ad_impressions
group by ad_campaign
)

select 
  ad_campaign,
  impressions,
  total_revenue,
  ROUND(
    (CAST(clicks AS FLOAT) / NULLIF(impressions, 0)) * 100,
    1
) AS CTR
from basic_query
where  impressions>15
order by CTR desc

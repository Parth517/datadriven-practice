with one_impression as(
  select ad_campaign,sq.user_id,count(clicked) as imp from ad_impressions ai
  join search_queries sq on sq.user_id=ai.user_id
  where lower(ad_campaign) not like '%sale%'
  group by ad_campaign,sq.user_id
),
 summed as (
select ad_campaign,sum(imp) as added from one_impression 
group by ad_campaign
)
select ad_campaign,(added/2) as impression_count from summed 
group by ad_campaign
order by impression_count desc

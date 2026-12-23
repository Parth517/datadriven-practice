select u.age_bucket,Sum(ad_imp.revenue) from ad_impressions ad_imp 
join users u on ad_imp.user_id=u.user_id
where age_bucket is not null
group by u.age_bucket
order by Sum(ad_imp.revenue) desc

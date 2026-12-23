SELECT 'inner_join' as join_type,
count(*) as row_count from users 
JOIN ad_impressions on users.user_id = ad_impressions.user_id
UNION ALL 
SELECT 'left_join' as join_type , 
count(*) as row_count from users 
LEFT JOIN ad_impressions on users.user_id = ad_impressions.user_id
UNION ALL
SELECT 'full_outer_join' as join_type , 
count(*) as row_count from users 
FULL OUTER JOIN ad_impressions on users.user_id = ad_impressions.user_id

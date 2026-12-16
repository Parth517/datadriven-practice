select user_id,
sum(
  Case when trim(lower(status))='delivered' then 1 else 0 end
) as delivered_count,
sum(
  Case when opened=true then 1 else 0 end
) as pending_count,
sum(
  Case when trim(lower(status))='failed' then 1 else 0 end
) as pending_count
from push_notifs
group by user_id

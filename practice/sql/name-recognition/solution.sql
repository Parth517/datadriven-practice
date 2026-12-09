select Distinct svc_name,
case 
  when trim(lower(svc_name)) like '%api%' then 'api_service'
  when trim(lower(svc_name)) like '%cache%' or trim(lower(svc_name)) like '%redis%' then 'cache_service'
  when trim(lower(svc_name)) like '%db%' or trim(lower(svc_name)) like '%postgres%' then '%database%' 
  else 'other'
  end as  category
from svc_health
order by svc_name
limit 10

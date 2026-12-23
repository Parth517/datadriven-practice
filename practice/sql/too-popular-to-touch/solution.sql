select 
  endpoint,
  count(Distinct user_id) as user_count 
from api_calls
group by endpoint
having Count(Distinct user_id)>60

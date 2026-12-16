select 
  email,
  count(email) as occurrence_count,
  min(signup_date) as earliest_signup,
  max(signup_date) as latest_signup
from users
group by email
having count(email)>1

select  DISTINCT trim(lower(author)) as author,
COUNT(DISTINCT trim(lower(env_name))) as env_name
from deploy_logs
where (trim(lower(env_name))) in('dev','staging','production')
group by (trim(lower(author)))
Having COUNT(DISTINCT trim(lower(env_name)))>=2
order by trim(lower(author))

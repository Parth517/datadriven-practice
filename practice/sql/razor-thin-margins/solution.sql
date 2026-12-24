select 
  case
    when profit>100 then 'high' 
    when profit>=0 and profit<100 then 'moderate'
    else 'negative' 
  end as tier,
  count(*) as order_count
from orders
group by tier

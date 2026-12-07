with pre_agg as (
  select category,product_name,total_amount from transactions trns
  join products prdcts on trns.product_id=prdcts.product_id
),
product_max as (
select category,product_name,sum(total_amount) as rev from pre_agg 
group by product_name
) 
select category,product_name,MAX(rev) as product_revenue
from product_max 
group by category

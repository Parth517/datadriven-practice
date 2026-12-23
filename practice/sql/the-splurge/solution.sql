select category,avg(total_amount)as avg_amount 
from transactions trns 
join products prdcts on trns.product_id=prdcts.product_id
group by category
order by avg_amount  desc
limit 3

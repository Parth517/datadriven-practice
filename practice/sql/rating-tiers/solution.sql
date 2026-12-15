select product_name,category,rating,
Dense_rank()over(
  Partition by category
  order by floor(rating,0) desc
) as postion
from products
where rating is not null

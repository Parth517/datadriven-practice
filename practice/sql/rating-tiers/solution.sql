select product_name,category,rating,
Dense_rank()over(
  Partition by category
  order by cast(floor(rating,0) as int) desc
) as postion
from products
where rating is not null

with pre_agg as(
  select product_name,category,rating,
  rank()Over(
    partition by category
    order by rating desc) as rnk
     from products
  where rating is not null 
)
  
select * from pre_agg where rnk=1
ORDER BY category, rating desc, product_name

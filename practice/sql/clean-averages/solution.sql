select 
  category,
  Count(product_id) as rated_products,
  Round(AVG(rating),1) from products
where rating is not null
group by category
Having rated_products >=3

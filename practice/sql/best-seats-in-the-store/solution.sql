with pre_agg as(
  select category,product_name,
  SUM(total_amount)Over(
    Partition by product_name
    order by  total_amount desc
  ) as rnk from transactions trns 
  join products prdcts on trns.product_id=prdcts.product_id
),agg as (
select Distinct product_name,category,rnk,
Row_NUMBER() over(
  Partition by category
  order by rnk desc
) as rev from pre_agg
  group by product_name
)
select  product_name,category,rnk from agg 
where rev<6

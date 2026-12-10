with pre_agg as(
  select 
    YEAR(transaction_date) as sales_year,
    category,
  count(transaction_id)  as transaction_count
    from transactions trns
  join products prdcts on trns.product_id=prdcts.product_id
  WHERE YEAR(transaction_date) >= YEAR(GETDATE()) - 2
  group by sales_year,category
),
agg_data as(
  select sales_year,
  category,
  transaction_count,
  DENSE_RANK() OVER(
    Partition by sales_year
    order by  transaction_count desc
  ) as rnk
  from pre_agg
)
select
  sales_year,
  category,
  transaction_count
  from agg_data 
where rnk=1

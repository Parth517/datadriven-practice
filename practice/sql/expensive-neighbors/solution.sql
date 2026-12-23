select *,
Dense_Rank()
Over(
  Partition by category
  order by price desc
) as position from products
where price is not null

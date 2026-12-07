with rnked as(
select *,
Dense_RANK() OVER(
order by amount desc
) as rnk from cloud_costs
)
select * from rnked
where rnk<=5

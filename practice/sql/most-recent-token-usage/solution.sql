with basic_data as(
select *,
rank()Over(
  Partition by owner_id
  order by last_used desc
) as rnk from api_tokens
) 
select * from basic_data 
where rnk=1
order by owner_id

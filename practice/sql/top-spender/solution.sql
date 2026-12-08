with pre_agg as (
select username,sum(total_amount) as total_spend from users usrs
join transactions trans on trans.user_id=usrs.user_id
join products prdcts on prdcts.product_id=trans.product_id
where prdcts.rating>=4
group by username
)

select * from pre_agg
where total_spend > (Select MAX(total_amount) from transactions)
group by username
order by total_spend desc

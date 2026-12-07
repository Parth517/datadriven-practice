select Sum (trns.total_amount)from users usrs
join transactions trns on usrs.user_id=trns.user_id
join products prdcts on trns.product_id=prdcts.product_id 
where trim(lower(usrs.username))='alice' and 
trim(lower(prdcts.category))='electronics' 
and rating>3.0

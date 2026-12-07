select region from  orders o 
where region is not null
and lower(trim(status)) in ('completed','shipped') 
and profit>1200
group by region

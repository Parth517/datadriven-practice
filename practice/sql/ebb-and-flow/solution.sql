with pre_agg as(
select 
  FORMAT(transaction_date,'yyyy-MM') as month,
  transaction_date,
  sum(total_amount) as revenue
from transactions
group by FORMAT(transaction_date,'yyyy-MM')
order by FORMAT(transaction_date,'yyyy-MM')
), agg as(
select Month,revenue,
lag(revenue) Over(
order by month
) as change
  from pre_agg
 ) select month,revenue,change,ROund((((revenue-change)/change)*100),2) as pct_change 
from agg

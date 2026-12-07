with monthly_rev as(
  select 
    transaction_date,
    FORMAT(transaction_date,'yyyy-MM') as month,
    Sum(total_amount) as monthly_revenue
    
  from transactions
  group by month
)
select month,monthly_revenue,
  Floor(AVG(monthly_revenue) OVER (
        ORDER BY Month
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ),0) AS Running_Avg
 from monthly_rev 
where YEAR(transaction_date)=2026
group by month

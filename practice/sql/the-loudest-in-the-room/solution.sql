Select client,Sum(blocked) as total_blocked from rate_limits
where endpoint='/api/v1/auth'
group by client 
order by  Sum(blocked) desc limit 2

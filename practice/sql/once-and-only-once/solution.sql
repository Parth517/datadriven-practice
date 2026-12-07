select endpoint,max(latency ) as rarest_highest from api_calls
group by endpoint
order by rarest_highest desc

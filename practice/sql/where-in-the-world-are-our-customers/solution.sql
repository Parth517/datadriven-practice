Select country,
  CAST(
    COUNT(country) * 100.0 / SUM(COUNT(country)) OVER()
    AS FLOAT
) AS share
from customers
group by country
order by share desc

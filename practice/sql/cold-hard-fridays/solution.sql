select 
Distinct cast(FLOOR(
    DATEDIFF(
        DAY,
        DATEADD(
            DAY,
            MOD(8 - DAYOFWEEKISO(DATE_TRUNC('YEAR', transaction_date)), 7),
            DATE_TRUNC('YEAR', transaction_date)
        ),
        transaction_date
    ) / 7
) + 1 as integer )AS week_number,
 AVG(
        CASE
            WHEN DAYOFWEEKISO(transaction_date) = 5
            THEN total_amount
        END
    ) AS avg_friday_amount
from transactions
where month(transaction_date) in (1,2,3) 
group by week_number
Having avg_friday_amount is not null

from pyspark.sql import functions as F
from pyspark.sql.window import Window

window_spec = Window.partitionBy("user_id").orderBy("transaction_date")
pre_agg = (
    transactions
    .withColumn(
        "previous_purchase",
        F.lag("transaction_date").over(window_spec)
    )
)
result = (
    pre_agg
    .filter(
        F.datediff(
            F.col("transaction_date"),
            F.col("previous_purchase")
        ).between(1, 7)
    )
    .select("user_id", "previous_purchase", "transaction_date")
)
display(result)


# with pre_agg as(
#   select user_id,
#   transaction_date,
#   lag(transaction_date)Over(
#     partition by user_id
#     order by transaction_date
#   ) as previous_purchase from transactions
# )
# select user_id,previous_purchase as transaction_date
# from pre_agg
# WHERE DATEDIFF(DAY, previous_purchase , transaction_date) BETWEEN 1 AND 7

from pyspark.sql import functions as F
from pyspark.sql.window import Window

# Daily aggregation
daily_spend = (
    cloud_costs
    .groupBy("bill_date")
    .agg(
        F.sum("amount").alias("daily_spend")
    )
)

# Cumulative spend
window_spec = (
    Window
    .orderBy("bill_date")
    .rowsBetween(Window.unboundedPreceding, Window.currentRow)
)

result_df = (
    daily_spend
    .withColumn(
        "cumulative_spend",
        F.sum("daily_spend").over(window_spec)
    )
)

result_df.show()


# select bill_date,
#   sum(amount) as daily_spend,
# Sum(SUM(amount)) Over(
#   order by bill_date
# ) as cumulative_spend
# from cloud_costs
# group by bill_date

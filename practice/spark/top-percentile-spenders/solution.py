from pyspark.sql import functions as F
from pyspark.sql.window import Window

# Step 1: Filter last 90 days and aggregate customer spending
pre_agg = (
    transactions
    .filter(
        F.col("transaction_date") >= F.date_sub(F.current_date(), 90)
    )
    .groupBy("user_id")
    .agg(
        F.sum("total_amount").alias("total_spend")
    )
)

# Step 2: Rank customers and calculate total customer count
rank_window = Window.orderBy(
    F.col("total_spend").desc(),
    F.col("user_id").asc()
)

agg_data = (
    pre_agg
    .withColumn("rnk", F.row_number().over(rank_window))
    .withColumn("total_customers", F.count("*").over(Window.partitionBy()))
)

# Step 3: Select top third
result = (
    agg_data
    .filter(
        F.col("rnk") <= F.ceil(F.col("total_customers") / 3.0)
    )
    .select("user_id", "total_spend")
    .orderBy(F.col("total_spend").desc())
)

display(result)



# WITH pre_agg AS (
#     SELECT
#         user_id,
#         SUM(total_amount) AS total_spend
#     FROM transactions
#     WHERE transaction_date >= DATEADD(DAY, -90, GETDATE())
#     GROUP BY user_id
# ),
# agg_data AS (
#     SELECT
#         user_id,
#         total_spend,
#         ROW_NUMBER() OVER (
#             ORDER BY total_spend DESC, user_id ASC
#         ) AS rnk,
#         COUNT(*) OVER() AS total_customers
#     FROM pre_agg
# )
# SELECT user_id, total_spend
# FROM agg_data
# WHERE rnk <= CEILING(total_customers / 3.0)
# ORDER BY total_spend DESC;

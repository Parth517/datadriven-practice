from pyspark.sql import functions as F
from pyspark.sql.window import Window

# Pre-aggregation
pre_agg = (
    transactions.alias("trns")
    .join(
        products.alias("prdcts"),
        on="product_id",
        how="inner"
    )
    .filter(
        F.year("transaction_date") >= F.year(F.current_date()) - 2
    )
    .groupBy(
        F.year("transaction_date").alias("sales_year"),
        F.col("category")
    )
    .agg(
        F.count("transaction_id").alias("transaction_count")
    )
)

# Ranking
window_spec = (
    Window
    .partitionBy("sales_year")
    .orderBy(F.col("transaction_count").desc())
)

agg_data = (
    pre_agg
    .withColumn("rnk", F.dense_rank().over(window_spec))
    .filter(F.col("rnk") == 1)
)

# Final output
result_df = agg_data.select(
    "sales_year",
    "category",
    "transaction_count"
)

result_df.show()

# with pre_agg as(
#   select 
#     YEAR(transaction_date) as sales_year,
#     category,
#   count(transaction_id)  as transaction_count
#     from transactions trns
#   join products prdcts on trns.product_id=prdcts.product_id
#   WHERE YEAR(transaction_date) >= YEAR(GETDATE()) - 2
#   group by sales_year,category
# ),
# agg_data as(
#   select sales_year,
#   category,
#   transaction_count,
#   DENSE_RANK() OVER(
#     Partition by sales_year
#     order by  transaction_count desc
#   ) as rnk
#   from pre_agg
#   Having rnk=1
# )
# select
#   sales_year,
#   category,
#   transaction_count
#   from agg_data 
# where rnk=1

from pyspark.sql import functions as F
from pyspark.sql import Window

pre_agg = (
  transactions
    .groupBy("user_id")
    .agg(F.sum("total_amount").alias("total_spend"))
)
window_spec = Window.orderBy(F.col("total_spend").desc())
result_df = (
  pre_agg
    .withColumn("rnk", F.dense_rank().over(window_spec))
    .filter(F.col("rnk") == 3)
    .select("user_id", "total_spend")
)
result_df.show()



# with pre_agg as(
#   select user_id,
#   SUM(total_amount) as total_spend,
#   dense_rank()Over(
#     order by SUM(total_amount) desc
#   ) as rnk 
#   from transactions trns
#   group by user_id
# )
# select user_id,total_spend from pre_agg
# where rnk=3

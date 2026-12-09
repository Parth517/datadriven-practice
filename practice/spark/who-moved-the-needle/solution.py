from pyspark.sql import functions as F
from pyspark.sql import Window

process_df = (
  ab_results
    .filter(F.col("test_name") == "onboarding_v3")
    .groupBy("user_id", "variant")
    .agg(F.sum("value").alias("total_value"))
)

window_spec = Window.orderBy(F.col("total_value").desc())

result_df = (
  process_df
    .withColumn("rnk", F.dense_rank().over(window_spec))
    .filter(F.col("rnk") <= 10)
)

result_df.show()

# with pre_agg as (
#   select variant,
#   user_id,
#   sum(value) as total_value,
#   dense_rank()
# over(
#   order by sum(value) desc
# ) as rnk 
#   from ab_results
#   where test_name='onboarding_v3'
#   group by user_id
#   order by total_value desc
# )
# select rnk,variant,user_id,total_value
#  from pre_agg 
#  where rnk<=10

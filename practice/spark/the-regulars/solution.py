from pyspark.sql import functions as F

pre_agg = (
    user_sessions
      .withColumn("month", F.date_format(F.col("session_start"), "yyyy_MM"))
      .select("user_id", "month")
      .distinct()
)

result_df = (
    pre_agg
      .groupBy("user_id")
      .agg(F.countDistinct("month").alias("month_count"))
      .filter(F.col("month_count") >= 3)
      .select("user_id")
)

result_df.show()


# with pre_agg as(
#   select *,format(session_start,'yyyy_MM') as month from user_sessions
#   group by user_id,month
# )
# select user_id from
# pre_agg
# group by user_id 
# having Count(Distinct month)>=3

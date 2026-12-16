from pyspark.sql import functions as F

pre_agg = (
    user_sessions
    .groupBy("user_id")
    .agg(
        F.count("*").alias("cnt"),
        F.countDistinct("user_id").alias("uc")
    )
)

result = (
    pre_agg
    .groupBy("cnt")
    .agg(
        F.sum("uc").alias("user_count")
    )
    .withColumnRenamed("cnt", "session_count")
)

display(result)


# with pre_agg as(
#   select user_id,count(*) as cnt,count(distinct user_id) as uc  
#   from user_sessions
#   group by user_id
# )
# select 
#   cnt as session_count,
#   sum(uc) as  user_count
# from pre_agg
# group by cnt

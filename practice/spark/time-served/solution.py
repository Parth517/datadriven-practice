from pyspark.sql import functions as F
from pyspark.sql import Window

# Window partitioned by scope
window_spec = Window.partitionBy("scope")

pre_agg = (
    api_tokens
    .filter(
        F.col("expires").isNull() |
        (F.col("expires") >= F.current_date())
    )
    .withColumn("earliest", F.min("issued").over(window_spec))
    .withColumn("latest", F.max("issued").over(window_spec))
    .withColumn(
        "days_spread",
        F.datediff(F.col("latest"), F.col("earliest"))
    )
)

result = (
    pre_agg
    .groupBy("scope", "days_spread")
    .agg(
        F.sum(
            F.when(F.col("issued") == F.col("earliest"), 1).otherwise(0)
        ).alias("tokens_at_earliest"),

        F.sum(
            F.when(F.col("issued") == F.col("latest"), 1).otherwise(0)
        ).alias("tokens_at_latest")
    )
    .orderBy(F.col("days_spread").desc())
)

display(result)



# with pre_agg as(
# select 
#   scope,
#   issued,
#   DATEDIFF(DAY, MIN(issued), MAX(issued)) as days_spread,
#   MIN(issued) OVER(
#   partition by scope
# ) AS earliest,
#   MAX(issued) OVER(
#   partition by scope
#   ) AS latest
# from api_tokens
# where expires is null or expires>=CURRENT_DATE()
# group by scope
# order by days_spread
# )
# select scope,days_spread,
# SUM(CASE WHEN issued = earliest THEN 1 ELSE 0 END) AS tokens_at_earliest,
# SUM(CASE WHEN issued = latest THEN 1 ELSE 0 END) AS tokens_at_latest
# from pre_agg
# group by scope
# order by days_spread desc

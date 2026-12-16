from pyspark.sql import functions as F
from pyspark.sql import Window

# Window to rank logs for each server and message
window_spec = Window.partitionBy("server_name", "message").orderBy("log_timestamp")

# Global window to get the latest timestamp
global_window = Window.partitionBy()

pre_agg = (
    server_logs
    .withColumn("rnk", F.row_number().over(window_spec))
    .withColumn("mx", F.max("log_timestamp").over(global_window))
)

result = (
    pre_agg
    .filter(
        (F.col("rnk") == 1) &
        (F.datediff(F.col("mx"), F.col("log_timestamp")) <= 90)
    )
    .select(
        "log_id",
        "server_name",
        "log_level",
        "message",
        "response_time_ms",
        "log_timestamp"
    )
    .orderBy("log_timestamp")
)

display(result)


# with pre_agg as(
# select *,
#   Row_number()OVER(
#   partition by  server_name,message
#   order by log_timestamp
# ) as rnk,
# MAX(log_timestamp)OVER() as mx
# from server_logs
# order by log_timestamp 
# )
# select log_id,server_name,log_level,
#   message,response_time_ms,log_timestamp
# from pre_agg
# where rnk=1 and datediff(DAY,log_timestamp,mx)<=90

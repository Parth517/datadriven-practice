from pyspark.sql import functions as F
from pyspark.sql import Window

window_spec = Window.partitionBy()

pre_agg = (
    repo_commits
    .filter(
        F.col("message").isNotNull() &
        (F.trim(F.col("message")) != "")
    )
    .withColumn("message", F.trim(F.col("message")))
    .withColumn("char_count", F.length(F.col("message")))
    .withColumn(
        "avg_msg_length",
        F.avg("char_count").over(window_spec)
    )
)

result = (
    pre_agg
    .filter(F.col("char_count") > F.col("avg_msg_length"))
    .select(
        "author",
        "message",
        F.col("char_count").alias("message_length")
    )
    .orderBy(F.col("char_count").desc())
)

display(result)


# with pre_agg as(
# SELECT 
#   author,
#   trim(message) as message,
#   LEN(trim(message)) AS char_count,
#   AVG(len(trim(message))) OVER() as avg_msg_length
# FROM repo_commits
# where message is not null and trim(message)<>''
# )
# select author,
# message,
# char_count as message_length
# from pre_agg
# where char_count>avg_msg_length
# order by char_count desc

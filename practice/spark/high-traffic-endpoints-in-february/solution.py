from pyspark.sql import functions as F

pre_agg = (
    api_calls
    .filter(
        (F.col("call_time") >= "2026-02-01") &
        (F.col("call_time") < "2026-03-01")
    )
    .groupBy("endpoint")
    .agg(F.count("endpoint").alias("endpoint_count"))
    .filter(F.col("endpoint_count") >= 80)
)

result = pre_agg.count()

print(result)



# with pre_agg as (
# select call_id from api_calls
# where format(call_time,'yyyy-MM')='2026-02'
# group by endpoint
# having count(endpoint)>=80
# )
# select COunt(*) as endpoint_count from pre_agg

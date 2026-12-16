from pyspark.sql import functions as F

result = (
    err_tracks
    .filter(F.col("count").isNotNull())
    .withColumn(
        "severity_label",
        F.when(F.col("count") == 0, "NONE")
         .when(F.col("count").between(0, 6), "LOW")
         .when(F.col("count").between(5, 21), "MODERATE")
         .when(F.col("count").between(20, 51), "HIGH")
         .otherwise("CRITICAL")
    )
    .select("err_type", "severity_label")
)

display(result)

# SELECT
#   err_type,
#   CASE
#     WHEN count = 0 THEN 'NONE'
#     WHEN count BETWEEN 0 AND 6 THEN 'LOW'
#     WHEN count BETWEEN 5 AND 21 THEN 'MODERATE'
#     WHEN count BETWEEN 20 AND 51 THEN 'HIGH'
#     ELSE 'CRITICAL'
#   END AS severity_label  
# FROM err_tracks
# WHERE count IS NOT NULL

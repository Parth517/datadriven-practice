from pyspark.sql import functions as F

result = (
    batch_jobs
    .groupBy("job_name")
    .agg(
        F.sum("rows_done").alias("total_rows_processed")
    )
    .withColumn(
        "tier",
        F.when(F.col("total_rows_processed") >= 700000000, "Outstanding")
         .when(F.col("total_rows_processed") >= 350000000, "Satisfactory")
         .when(F.col("total_rows_processed") >= 200000000, "Unsatisfactory")
         .otherwise("Poor")
    )
    .orderBy(F.col("total_rows_processed").desc())
)

display(result)

# SELECT
#     job_name,
#     SUM(rows_done) AS total_rows_processed,
#     CASE
#         WHEN SUM(rows_done) >= 700000000 THEN 'Outstanding'
#         WHEN SUM(rows_done) >= 350000000 THEN 'Satisfactory'
#         WHEN SUM(rows_done) >= 200000000 THEN 'Unsatisfactory'
#         ELSE 'Poor'
#     END AS tier
# FROM batch_jobs
# GROUP BY job_name
# ORDER BY total_rows_processed DESC;

from pyspark.sql import functions as F
from pyspark.sql.window import Window

window_spec = Window.rowsBetween(
    Window.unboundedPreceding,
    Window.unboundedFollowing
)

result = (
    customers
    .groupBy("country")
    .agg(F.count("country").alias("country_count"))
    .withColumn(
        "total_count",
        F.sum("country_count").over(window_spec)
    )
    .withColumn(
        "share",
        (F.col("country_count") * 100.0 / F.col("total_count")).cast("float")
    )
    .select("country", "share")
    .orderBy(F.col("share").desc())
)

display(result)

# Select country,
#   CAST(
#     COUNT(country) * 100.0 / SUM(COUNT(country)) OVER()
#     AS FLOAT
# ) AS share
# from customers
# group by country
# order by share desc

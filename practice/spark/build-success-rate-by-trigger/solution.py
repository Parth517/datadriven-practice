from pyspark.sql import functions as F

result = (
    ci_builds
    .groupBy("trigger")
    .agg(
        F.count("*").alias("total_builds"),

        (
            F.sum(
                F.when(
                    F.trim(F.lower(F.col("status"))) == "success", 1
                ).otherwise(0)
            ).cast("double") / F.count("*")
        ).alias("percentage")
    )
)

display(result)


# select trigger, 
# count(*) total_builds,
# Cast (Sum(
#   case when trim(lower(status))='success' then 1 else 0 end
# )as float)/count(*) AS percentage
# from ci_builds
# group by trigger

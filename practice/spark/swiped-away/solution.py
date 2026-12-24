from pyspark.sql import functions as F

result = (
    push_notifs
    .groupBy("user_id")
    .agg(
        F.sum(
            F.when(
                F.trim(F.lower(F.col("status"))) == "delivered", 1
            ).otherwise(0)
        ).alias("delivered_count"),

        F.sum(
            F.when(F.col("opened") == True, 1).otherwise(0)
        ).alias("opened_count"),

        F.sum(
            F.when(
                F.trim(F.lower(F.col("status"))) == "failed", 1
            ).otherwise(0)
        ).alias("failed_count")
    )
)

display(result)



# select user_id,
# sum(
#   Case when trim(lower(status))='delivered' then 1 else 0 end
# ) as delivered_count,
# sum(
#   Case when opened=true then 1 else 0 end
# ) as pending_count,
# sum(
#   Case when trim(lower(status))='failed' then 1 else 0 end
# ) as pending_count
# from push_notifs
# group by user_id

from pyspark.sql import functions as F

sessions_agg = (
    user_sessions
    .groupBy("user_id")
    .agg(
        F.max("session_start").alias("last_login")
    )
)
transactions_agg = (
    transactions
    .groupBy("user_id")
    .agg(
        F.sum("total_amount").alias("total_amount")
    )
)
result = (
    users
    .filter(F.col("account_status") == "active")
    .join(sessions_agg, "user_id", "left")
    .join(transactions_agg, "user_id", "left")
    .withColumn(
        "total_amount",
        F.coalesce(F.col("total_amount"), F.lit(0))
    )
    .filter(
        (F.col("last_login") < F.expr("current_timestamp() - INTERVAL 90 DAYS")) |
        F.col("last_login").isNull()
    )
    .select(
        "username",
        "account_status",
        "last_login",
        "total_amount"
    )
)

display(result)


# select 
#   username,
#   account_status,
#   MAX(session_start) as last_login,
#   COALESCE(total_amount,0) 
# from users usrs
# left join user_sessions usrs_sessions on usrs.user_id=usrs_sessions.user_id
# left join transactions trns on trns.user_id=usrs.user_id
# where account_status='active'
# group by usrs.user_id
# HAVING last_login <= DATEADD(DAY, -90, GETDATE()) or last_login is null

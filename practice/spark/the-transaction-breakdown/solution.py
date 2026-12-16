from pyspark.sql import functions as F

result = transactions.agg(
    F.count(
        F.when(
            (F.col("transaction_date") >= F.date_sub(F.lit("2026-09-17"), 30)) &
            (F.col("transaction_date") < F.lit("2026-09-17")),
            1
        )
    ).alias("last_30"),

    F.count(
        F.when(
            (F.col("transaction_date") >= F.date_sub(F.lit("2026-09-17"), 180)) &
            (F.col("transaction_date") < F.lit("2026-09-17")),
            1
        )
    ).alias("last_180"),

    F.count(
        F.when(
            F.col("transaction_date") < F.lit("2026-09-17"),
            1
        )
    ).alias("all_time")
)

display(result)


# SELECT
#     COUNT(CASE
#         WHEN transaction_date >= DATEADD(DAY, -30, '2026-09-17')
#          AND transaction_date < '2026-09-17'
#         THEN 1
#     END) AS last_30,
#     COUNT(CASE
#         WHEN transaction_date >= DATEADD(DAY, -180, '2026-09-17')
#          AND transaction_date < '2026-09-17'
#         THEN 1
#     END) AS last_180,
#     COUNT(CASE
#         WHEN transaction_date < '2026-09-17'
#         THEN 1
#     END) AS all_time
# FROM transactions;

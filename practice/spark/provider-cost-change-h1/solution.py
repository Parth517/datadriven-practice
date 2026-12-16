from pyspark.sql import functions as F
jan_agg = (
    cloud_costs
    .filter(F.month("bill_date") == 1)
    .withColumn("provider", F.upper(F.trim(F.col("provider"))))
    .groupBy("provider")
    .agg(
        F.avg("amount").alias("jan_amount")
    )
)
july_agg = (
    cloud_costs
    .filter(F.month("bill_date") == 7)
    .withColumn("provider", F.upper(F.trim(F.col("provider"))))
    .groupBy("provider")
    .agg(
        F.avg("amount").alias("july_amount")
    )
)
result = (
    jan_agg
    .join(july_agg, "provider", "inner")
    .withColumn(
        "amount_change",
        F.col("july_amount") - F.col("jan_amount")
    )
    .select("provider", "amount_change")
)

display(result)


# with jan_agg as(
#   select 
#     trim(UPPER(provider)) as provider,
#     AVG(amount) as amount
#   from cloud_costs
#   where MONTH(bill_date)=1
#   group by trim(UPPER(provider))
# ),
# july_agg as(
#   select 
#     trim(UPPER(provider)) as provider,
#     AVG(amount) as amount
#   from cloud_costs
#   where MONTH(bill_date)=7
#   group by trim(UPPER(provider))
# )
# select jan_agg.provider,
# (july_agg.amount-jan_agg.amount) as amount_change
# from jan_agg 
# join july_agg  on jan_agg.provider=july_agg.provider

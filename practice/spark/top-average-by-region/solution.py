from pyspark.sql import functions as F

result = (
    transactions.alias("trns")
    .join(
        products.alias("prdcts"),
        F.col("trns.product_id") == F.col("prdcts.product_id")
    )
    .groupBy(F.col("prdcts.category"))
    .agg(
        F.avg(F.col("trns.total_amount")).alias("avg_amount")
    )
    .orderBy(F.col("avg_amount").desc())
    .limit(3)
)

display(result)

# select category,avg(total_amount)as avg_amount 
# from transactions trns 
# join products prdcts on trns.product_id=prdcts.product_id
# group by category
# order by avg_amount  desc
# limit 3

from pyspark.sql import functions as F
from pyspark.sql import Window

window_spec=Window.partitionBy('category').orderBy(
    F.floor(F.col("rating")).desc()
  )

result=(
    products
  .filter(F.col("rating").isNotNull())
  .withColumn("position",F.dense_rank().over(window_spec))
  .select("product_name","category","rating","position")
  )

display(result)

# select product_name,category,rating,
# Dense_rank()over(
#   Partition by category
#   order by floor(rating,0) desc
# ) as postion
# from products
# where rating is not null

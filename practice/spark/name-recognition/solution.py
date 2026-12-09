from pyspark.sql import functions as F

data=(
  svc_health
  .select("svc_name").distinct()
  .withColumn("category",
  F.when(F.col("svc_name").like('%api%'),'api_service')
   .when((F.col("svc_name").like('%cache%'))|(F.col("svc_name").like('%redis%')),'cache_service')
   .when((F.col("svc_name").like('%db%'))|(F.col("svc_name").like('%postgres%')),'database')
   .otherwise("other")
  )
  .orderBy("svc_name")
)


data.show(10)

# -- select Distinct svc_name,
# -- case 
# --   when trim(lower(svc_name)) like '%api%' then 'api_service'
# --   when trim(lower(svc_name)) like '%cache%' or trim(lower(svc_name)) like '%redis%' then 'cache_service'
# --   when trim(lower(svc_name)) like '%db%' or trim(lower(svc_name)) like '%postgres%' then '%database%' 
# --   else 'other'
# --   end as  category
# -- from svc_health
# -- order by svc_name
# -- limit 10

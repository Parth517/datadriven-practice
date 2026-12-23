from pyspark.sql import functions as F

result = (
    pod_assignments.alias("pd_assign")
    .join(
        alert_events.alias("alrt_events"),
        F.col("pd_assign.svc_name") == F.col("alrt_events.svc_name"),
        "left"
    )
    .groupBy(F.col("pd_assign.svc_name"))
    .agg(
        F.countDistinct("assignment_id").alias("assignment_count"),
        F.countDistinct("alert_id").alias("alert_count")
    )
)

display(result)





# select 
#   pd_assign.svc_name,
#   count(distinct assignment_id) as assignment_count,
#   count(distinct  alert_id) as alert_count
# from pod_assignments pd_assign
# left join alert_events alrt_events on 
# pd_assign.svc_name=alrt_events.svc_name
# group by pd_assign.svc_name

SELECT
  em1.metric_value AS metric_value_1,
  em2.metric_value AS metric_value_2
FROM employee_metrics AS em1
INNER JOIN employee_metrics AS em2
  ON em1.metric_value < em2.metric_value
    AND (em1.metric_value * em2.metric_value) > 11
ORDER BY metric_value_1, metric_value_2


-- from pyspark.sql import functions as F
-- result = (
--     employee_metrics.alias("em")
--     .crossJoin(employee_metrics.alias("em2"))
--     .filter(
--         (F.col("em.metric_value") * F.col("em2.metric_value") > 11.00) &
--         (F.col("em2.metric_value") > F.col("em.metric_value"))
--     )
--     .select(
--         F.col("em.metric_value").alias("metric_value_1"),
--         F.col("em2.metric_value").alias("metric_value_2")
--     )
--     .orderBy("metric_value_1", "metric_value_2")
-- )
-- display(result)


-- # select 
-- #   em.metric_value as metric_value_1,
-- #   em2.metric_value as metric_value_2 
-- # from employee_metrics em
-- # cross join employee_metrics em2 
-- # where (em.metric_value * em2.metric_value)>11.00
-- # and em2.metric_value >em.metric_value
-- # order by metric_value_1,metric_value_2

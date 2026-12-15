SELECT
    em1.metric_value AS value1,
    em2.metric_value AS value2,
    em3.metric_value AS value3
FROM employee_metrics em1
JOIN employee_metrics em2
    ON em1.metric_id < em2.metric_id
JOIN employee_metrics em3
    ON em2.metric_id < em3.metric_id

WHERE ROUND(
    em1.metric_value + em2.metric_value + em3.metric_value, 2
) = 25.00;

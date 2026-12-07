select log_level,count(log_level) as total_count from server_logs
where log_level in ('CRITICAL','ERROR','WARN')
group by log_level

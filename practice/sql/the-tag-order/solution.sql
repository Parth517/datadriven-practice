select log_id,trim(lower(env_name)) from deploy_logs 
where trim(lower(status))='failed'

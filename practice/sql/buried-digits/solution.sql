select REPLACE(svc_name, '', ''),CAST(REPLACE(REPLACE(version, 'v', ''), '.', '') as int) as version_num  from deploy_logs
where env_name='staging'

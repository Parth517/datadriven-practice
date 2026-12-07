select MONTH(start_at) as month,count(*) as pipeline_runs from data_pipes
where dur_secs is not null
group by MONTH(start_at) 
order by pipeline_runs desc limit 1

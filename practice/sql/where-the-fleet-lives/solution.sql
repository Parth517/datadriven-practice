select region,count(node_id) as node_count from infra_nodes
WHERE region IN (
    'us-east-1',
    'us-west-2',
    'eu-west-1',
    'eu-central-1',
    'ap-southeast-1',
    'ap-northeast-1'
)
group by region
order by node_count desc

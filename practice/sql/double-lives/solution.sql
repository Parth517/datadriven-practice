with pre_agg as(
  Select sender_id from chat_msgs
  where channel='#engineering'
  Intersect
  Select sender_id from chat_msgs
)
  
select Distinct pg.sender_id from chat_msgs cm
join pre_agg pg on cm.sender_id=pg.sender_id
where cm.channel='#data-team'

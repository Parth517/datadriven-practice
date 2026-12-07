with agg as(
  select channel,sender_id,
  COUNT(sender_id) as msg_count from chat_msgs
    where sent_at>='2026-07-01 00:00:00'
  group by channel,sender_id
), final_agg as(
  select  channel,sender_id,msg_count,
  Dense_RANK()
  Over(
    partition by channel
    order by msg_count desc
  ) as rnk
  from agg 
  order by channel
)
select channel,sender_id,msg_count from final_agg 
where rnk=1

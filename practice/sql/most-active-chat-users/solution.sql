with replies_agg as(
  select sender_id,count(reply_to) as reply_count from chat_msgs
  group by sender_id
  order by reply_count  desc
)
  select 
  DENSE_Rank()OVER(
    order by reply_count desc
  ) as standing,sender_id,reply_count 
    from replies_agg 
    order by reply_count desc

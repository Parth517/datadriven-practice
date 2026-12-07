with summry as(
  select *,
  CAST(sent_at AS DATE) AS message_date,
      SUM(CASE
          WHEN edited = 1 THEN 1
          ELSE 0
      END) AS edited_messages,

      SUM(CASE
          WHEN edited = 0 THEN 1
          ELSE 0
      END) AS non_edited_messages
  from chat_msgs
  GROUP BY CAST(sent_at AS DATE)
  ORDER BY message_date
)
select * from summry
where edited_messages>non_edited_messages

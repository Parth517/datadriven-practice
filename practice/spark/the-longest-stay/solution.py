from pyspark.sql import functions as F

result_df = (
  users
    .join(user_sessions, on="user_id", how="left")
    .groupBy("user_id", "username")
    .agg(
      F.count("session_id").alias("session_count"),
      F.max("session_duration_sec").alias("longest_session_sec")
    )
)

result_df.show()

# select 
#   Distinct username,
#   usrs.user_id,
#   Count(session_id) as session_count,
#   Max(session_duration_sec) as longest_session_sec
# from users usrs
# left join user_sessions usrs_session on usrs.user_id=usrs_session.user_id
# group by usrs.username

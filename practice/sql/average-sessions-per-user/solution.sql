with pre_agg as(
  select Count(session_id) as sessions_per_user from user_sessions
  group by user_id
)
  select Avg(sessions_per_user ) as avg_sessions_per_user from pre_agg

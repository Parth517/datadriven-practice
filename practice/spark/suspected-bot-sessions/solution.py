from pyspark.sql import functions as F

result = (
    user_sessions
    .filter(
        (F.col("session_duration_sec").isNotNull()) &
        (F.col("session_duration_sec") < 100) &
        (F.year(F.col("session_start")) == 2026)
    )
    .select(
        "session_id",
        "user_id",
        "session_duration_sec"
    )
)

display(result)

# select 
#   session_id,
#   user_id,
#   session_duration_sec
# from user_sessions
# where session_duration_sec is not null and session_duration_sec<100
# and YEAR(session_start)=2026

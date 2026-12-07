SELECT
    DAYOFWEEK(event_timestamp)-1,
    COUNT(DAYOFWEEK(event_timestamp))
FROM event_data
where DAYOFWEEK(event_timestamp) in(1, 2, 7)
GROUP BY DAYOFWEEK(event_timestamp)
;

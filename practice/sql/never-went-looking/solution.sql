select usrs.username,usrs.signup_date FROM users usrs
left join search_queries srch_quries on usrs.user_id=srch_quries.user_id
where srch_quries.user_id is null
order by usrs.signup_date desc

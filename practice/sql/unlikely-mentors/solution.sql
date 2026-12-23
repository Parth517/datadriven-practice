select Distinct usrs.user_id, usrs2.user_id from users usrs
join users usrs2 on usrs.account_status=usrs2.account_status
where usrs.age_bucket!=usrs2.age_bucket and YEAR(usrs.signup_date) !=YEAR(usrs2.signup_date)
AND usrs.user_id < usrs2.user_id
order by usrs.user_id

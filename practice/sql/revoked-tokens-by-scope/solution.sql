select scope,count(token_id) from api_tokens
where trim(lower(status))='revoked' and (expires>='2025-12-01'or expires is null)
group by scope
order by scope

select Count(Distinct owner_id) as distinct_owners from api_tokens
where 
  -- lower(status) not in ('revoked','expired')
-- and 
Year(issued)=2026

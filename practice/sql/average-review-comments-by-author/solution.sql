-- with cr as(
--   select author as author,AVG(Comments) as avg_comments
--   from code_reviews
--   group by author
-- ),
-- rc as(
--   Select author as author,min(commit_at) as earliest_commit
--   from repo_commits
--   group by author
-- )
-- select rc.author,avg_comments,earliest_commit from rc
-- join cr on rc.author=cr.author

select 
  cr.author,
  AVG(comments) as avg_comments,
  Min(commit_at) as earliest_commit
from code_reviews cr
join repo_commits rc on cr.author=rc.author
group by cr.author

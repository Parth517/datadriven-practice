with pre_agg as(
  select *,
  dense_rank() over(
    order by rows_done desc
  ) as rnk from batch_jobs
)
select sum(rows_done) as total_rows from pre_agg
where rnk<11

-- Test to verify that fact_postings_daily has active postings
select count(*) as active_postings_count
from {{ ref('fact_postings_daily') }}
where is_active = 1

-- Test to verify that fact_posting_clicks_daily has click data
select count(*) as clicks_count
from {{ ref('fact_posting_clicks_daily') }}
where clicks > 0

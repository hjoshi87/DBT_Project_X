
-- models/marts/jobs/fact_posting_clicks_daily.sql
{{ config(materialized='table') }}

with clicks as (
  select * from {{ ref('stg_job_posting_clicks') }}
),
agg as (
  select
    job_posting_id,
    created_date as date_day,
    count(*) as clicks
  from clicks
  where created_date is not null
  group by 1,2
),
postings_daily as (
  select
    job_posting_id,
    date_day
  from {{ ref('fact_postings_daily') }}
)
select
  p.job_posting_id,
  p.date_day,
  coalesce(a.clicks, 0) as clicks
from postings_daily p
left join agg a
  on p.job_posting_id = a.job_posting_id
 and p.date_day = a.date_day

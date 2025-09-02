
-- models/marts/jobs/fact_postings_daily.sql
{{ config(materialized='table') }}

with p as (
  select * from {{ ref('stg_job_postings') }}
),
calendar as (
  select date_day from {{ ref('dim_date') }}
  where date_day >= '2025-01-01'  -- Focus on relevant date range
    and date_day <= '2025-12-31'
),
expanded as (
  select
    p.job_posting_id,
    c.date_day,
    iff(
      p.activated_at is not null
      and c.date_day >= p.activated_at
      and (p.deactivated_at   is null or c.date_day <= p.deactivated_at)
      and (p.expired_at       is null or c.date_day <= p.expired_at),
      1, 0
    ) as is_active
  from p
  cross join calendar c
  where p.activated_at is not null  -- Only include postings with activation dates
)
select * from expanded

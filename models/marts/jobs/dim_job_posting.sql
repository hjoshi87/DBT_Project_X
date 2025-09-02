
-- models/marts/jobs/dim_job_posting.sql
{{ config(materialized='incremental', unique_key='job_posting_id', on_schema_change='sync_all_columns') }}

with base as (
  select * from {{ ref('stg_job_postings') }}
),
-- latest record per posting_id (this sample treats source as current-snapshot)
latest as (
  select * from base
),
final as (
  select
    job_posting_id,
    order_id,
    company_profile_id,
    job_title,
    posting_country,
    posting_format,
    is_small_screen_ready,
    status_name,
    cast(created_at as date) as created_at,
    cast(activated_at as date) as activated_at,
    cast(deactivated_at as date) as deactivated_at,
    cast(expired_at as date) as expired_at,
    cast(last_visible_date as date) as last_visible_date,
    concat('POSTING_', job_posting_id::string) as posting_sk
  from latest
)
select * from final
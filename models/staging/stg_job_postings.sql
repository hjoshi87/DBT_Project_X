
-- models/staging/stg_job_postings.sql
with source as (
    select * from {{ source('public', 'job_postings') }}
),
typed as (
    select
        cast(job_posting_id as varchar) as job_posting_id,
        -- Robust parsing: parse timestamps, then cast to date for modeling
        cast(try_to_timestamp_ntz(created_at, 'YYYY-MM-DD HH24:MI:SS.FF') as date) as created_at,
        cast(try_to_timestamp_ntz(expired_at, 'YYYY-MM-DD HH24:MI:SS.FF') as date) as expired_at,
        cast(try_to_timestamp_ntz(activated_at, 'YYYY-MM-DD HH24:MI:SS.FF') as date) as activated_at,
        cast(try_to_timestamp_ntz(deactivated_at, 'YYYY-MM-DD HH24:MI:SS.FF') as date) as deactivated_at,
        cast(order_id as varchar) as order_id,
        cast(company_profile_id as varchar) as company_profile_id,
        try_to_date(last_visible_date,'DD-MM-YYYY') as last_visible_date,
        status_name,
        posting_format,
        cast(is_small_screen_ready as boolean) as is_small_screen_ready,
        job_title,
        posting_country
    from source
)
select * from typed

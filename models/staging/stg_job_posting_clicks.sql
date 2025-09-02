
-- models/staging/stg_job_posting_clicks.sql
with source as (
    select * from {{ source('public', 'job_posting_clicks') }}
),
renamed as (
    select
        -- Fix the date parsing for DD-MM-YYYY format
        try_to_date(created_date, 'DD-MM-YYYY') as created_date,
        try_to_date(created_at, 'YYYY-MM-DD') as created_at,
        try_to_date(created_at_local_time, 'YYYY-MM-DD') as created_at_local_time,
        visit_id,
        visitor_id,
        user_id,
        login_status,
        application_name,
        activity_platform,
        browser,
        operating_system_type,
        mobile_device_type,
        geo_region,
        geo_country_code,
        visit_num,
        to_timestamp(visit_start_time_gmt) as visit_start_time_gmt,
        to_timestamp(last_hit_time_gmt) as last_hit_time_gmt,
        site_section,
        track_action_prop,
        cast(posting_id as varchar) as job_posting_id
    from source
)
select * from renamed

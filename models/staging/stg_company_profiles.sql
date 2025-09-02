
-- models/staging/stg_company_profiles.sql

{{ config(materialized='view') }}
select
    company_profile_id,
    company_name,
    slug,
    industry_code,
    visible_flag,
    countryid,
    created_by,
    company_id,
    company_status,
    created_at,
    valid_from,
    valid_to

from {{ source('public', 'company_profiles') }}

{{ config(materialized='table') }}

select
    concat(company_profile_id, '_', coalesce(created_at::string, '1900-01-01')) as company_sk,
    company_profile_id,
    company_name,
    industry_code,
    countryid,
    company_status,
    created_at as valid_from,
    valid_to
from {{ source('public', 'company_profiles') }}

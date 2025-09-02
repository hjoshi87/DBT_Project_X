{% snapshot company_profiles_snapshot %}
{{
    config(
        target_schema='SNAPSHOTS',
        unique_key='company_profile_id',
        strategy='timestamp',
        updated_at='created_at'
    )
}}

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
    created_at
from {{ source('public', 'company_profiles') }}

{% endsnapshot %}

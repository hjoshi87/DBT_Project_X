
-- models/staging/stg_job_orders.sql
with 

source as (
    select 
    * 
    
    from {{ source('public', 'job_orders') }}
),

typed as (
    select
        cast(order_id as varchar) as order_id,
        try_to_decimal(order_amount) as order_amount,
        order_contract_list,
        service_offering_group,
        order_duration,
        order_created_at,
        product_type,
        cast(company_profile_id as varchar) as company_profile_id,
        billing_strategy,
        cast(is_pay_per_click as boolean) as is_pay_per_click,
        cast(is_paid as boolean) as is_paid,
        cast(is_online_sales_type as boolean) as is_online_sales_type,
        business_model
    from source
)

select * from typed

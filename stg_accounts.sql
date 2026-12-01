with source as (
    select *
    from {{ source('raw', 'accounts') }}
),
cleaned as (
    select
        cast(account_id as int64) as account_id,
        trim(company_name) as company_name,
        nullif(trim(industry), '') as industry,
        upper(nullif(trim(region), '')) as region,
        safe_cast(signup_date as date) as signup_date,
        safe_cast(updated_at as timestamp) as updated_at
    from source
)
select * from cleaned

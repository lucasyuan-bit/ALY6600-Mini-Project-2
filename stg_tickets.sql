with source as (
    select *
    from {{ source('raw', 'tickets') }}
),
cleaned as (
    select
        cast(ticket_id as int64) as ticket_id,
        cast(account_id as int64) as account_id,
        safe_cast(opened_at as timestamp) as opened_at,
        safe_cast(closed_at as timestamp) as closed_at,
        lower(trim(priority)) as priority,
        trim(category) as category,
        lower(trim(status)) as status,
        safe_cast(updated_at as timestamp) as updated_at
    from source
)
select * from cleaned

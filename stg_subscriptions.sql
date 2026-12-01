with source as (
    select *
    from {{ source('raw', 'subscriptions') }}
),
cleaned as (
    select
        cast(subscription_id as int64) as subscription_id,
        cast(account_id as int64) as account_id,
        trim(plan) as plan,
        cast(seats as int64) as seats,
        cast(mrr as numeric) as mrr,
        lower(trim(status)) as status,
        safe_cast(started_at as date) as started_at,
        safe_cast(updated_at as timestamp) as updated_at,
        case when cast(mrr as numeric) = 99999 then true else false end as is_mrr_outlier
    from source
)
select * from cleaned

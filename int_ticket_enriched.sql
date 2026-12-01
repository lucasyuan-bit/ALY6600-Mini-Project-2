with tickets as (
    select *
    from {{ ref('stg_tickets') }}
),
accounts as (
    select *
    from {{ ref('stg_accounts') }}
),
joined as (
    select
        t.ticket_id,
        t.account_id,
        a.company_name,
        a.industry,
        a.region,
        t.opened_at,
        t.closed_at,
        t.priority,
        t.category,
        t.status,
        t.updated_at,
        case
            when t.closed_at is not null
            then timestamp_diff(t.closed_at, t.opened_at, hour)
        end as resolution_hours
    from tickets t
    left join accounts a
        on t.account_id = a.account_id
)
select * from joined

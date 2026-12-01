with ticket_dates as (
    select date(opened_at) as full_date
    from {{ ref('stg_tickets') }}
    where opened_at is not null

    union distinct

    select date(closed_at) as full_date
    from {{ ref('stg_tickets') }}
    where closed_at is not null
)
select
    cast(format_date('%Y%m%d', full_date) as int64) as date_key,
    full_date,
    extract(year from full_date) as year,
    extract(quarter from full_date) as quarter,
    extract(month from full_date) as month_number,
    format_date('%B', full_date) as month_name,
    extract(day from full_date) as day_of_month,
    format_date('%A', full_date) as day_name,
    extract(dayofweek from full_date) in (1, 7) as is_weekend
from ticket_dates

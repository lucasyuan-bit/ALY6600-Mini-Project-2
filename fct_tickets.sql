select
    ticket_id,
    account_id,
    cast(format_date('%Y%m%d', date(opened_at)) as int64) as opened_date_key,
    case
        when closed_at is not null
        then cast(format_date('%Y%m%d', date(closed_at)) as int64)
    end as closed_date_key,
    opened_at,
    closed_at,
    priority,
    category,
    status,
    resolution_hours
from {{ ref('int_ticket_enriched') }}

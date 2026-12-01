-- Business rule:
-- A support ticket cannot close before it was opened.
-- If this test returns rows, resolution_hours would become negative and
-- downstream service-performance reporting would be incorrect.

select
    ticket_id,
    opened_at,
    closed_at
from {{ ref('stg_tickets') }}
where closed_at is not null
  and closed_at < opened_at

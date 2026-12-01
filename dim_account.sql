select
    account_id,
    company_name,
    industry,
    region,
    signup_date
from {{ ref('stg_accounts') }}

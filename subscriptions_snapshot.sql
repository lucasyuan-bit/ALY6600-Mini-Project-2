{% snapshot subscriptions_snapshot %}

{{
    config(
        target_schema='mp2_snapshots',
        unique_key='subscription_id',
        strategy='timestamp',
        updated_at='updated_at'
    )
}}

select
    subscription_id,
    account_id,
    plan,
    seats,
    mrr,
    status,
    started_at,
    updated_at
from {{ ref('stg_subscriptions') }}

{% endsnapshot %}

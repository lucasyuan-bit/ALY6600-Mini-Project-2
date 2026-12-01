# CloudDesk Mini Project 2

Three-layer dbt project for the CloudDesk SaaS dataset.

## Layer flow

Raw BigQuery tables -> staging -> intermediate -> marts

- Staging uses `source()` only.
- Intermediate and marts use `ref()` only.
- Marts are materialized as tables in `dbt_project.yml`.
- `subscriptions_snapshot` tracks subscription history with an SCD Type 2 timestamp snapshot.

## Expected raw tables

Upload the four CSVs to a BigQuery dataset named `mp2_raw`:

- `mp2_accounts`
- `mp2_subscriptions`
- `mp2_users`
- `mp2_tickets`

If your raw dataset has another name, change `raw_dataset` in `dbt_project.yml`.

## Run order

```bash
dbt debug
dbt run
dbt snapshot
dbt test
```

For the assignment screenshots, capture the successful `dbt run` and `dbt test` outputs. Also run `dbt snapshot` so the required snapshot table is created.

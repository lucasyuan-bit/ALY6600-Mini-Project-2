# Test Annotations

The project includes more than the five required tests. The following five cover the required variety.

| Test Type | Test | Why it matters | What would break if it failed |
|---|---|---|---|
| unique | `stg_tickets.ticket_id` | The fact grain is one row per ticket. | Duplicate IDs would duplicate ticket counts and violate the fact-table grain. |
| not_null | `stg_accounts.account_id` | Every account must be identifiable. | NULL account IDs would prevent subscriptions, users, and tickets from joining to an account. |
| accepted_values | `stg_subscriptions.status` | The raw source uses inconsistent casing, so staging normalizes status to `active` or `churned`. | Unexpected values would create inconsistent subscription-status groups in downstream reporting. |
| relationships | `stg_tickets.account_id -> stg_accounts.account_id` | Every support ticket should belong to a real account. | Orphan tickets could disappear from account-level joins and produce incomplete reporting. |
| custom SQL | `assert_ticket_closed_after_opened.sql` | A ticket cannot close before it opens. | Negative resolution times would make support performance metrics invalid. |

Additional tests are included on user email, user/account relationships, ticket status and priority, mart primary keys, and mart relationships.

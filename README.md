# Database & ETL development

I build SQL pipelines and reporting systems. My open-source work focuses on query correctness in PostgreSQL and Apache DataFusion. I use small datasets to isolate a surprising result, then compare execution plans and test the behavior across versions.

## PostgreSQL · When a subtotal becomes a grand total

A paginated query returned the grand total where the fifth row should have been a subtotal. The planner had removed a self-join and treated the two sort keys as equivalent. But `CUBE` can replace either key with `NULL` independently, so both keys still matter.

I tested [the proposed fix for bug #19800](https://commitfest.postgresql.org/patch/7774/) on PostgreSQL 20devel. With self-join elimination enabled, 18 of my 24 checks returned incorrect results before the patch. All 24 passed with the patch. With the optimization disabled, both builds passed all 24 controls.

[Run the two-row SQL example](https://github.com/Jesster58/Jesster58/blob/main/sql/subtotal-pagination.sql) · [Read the original report](https://www.postgresql.org/message-id/19800-2f4fc7fcfb9a17a1%40postgresql.org)

## Apache DataFusion · SQL semantics and regression testing

- **[Choosing a reporting day](https://github.com/apache/datafusion/pull/28788)** — I proposed documentation showing why an event at 1 a.m. on January 1 in Kolkata can land in a daily bin labeled December 31. The example compares local calendar days with UTC-aligned intervals.
- **[Filtered counts over nested aggregates](https://github.com/apache/datafusion/issues/28678#issuecomment-8097415935)** — I reduced an optimizer assertion to four lines of SQL and verified that the query failed on 56.0.0 and returned the expected `NULL` on the development build.

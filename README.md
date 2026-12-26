# Database & ETL development

I build SQL pipelines and reporting systems. My public projects explore how to load corrections safely, preserve historical context, and catch queries that return plausible but incorrect results.

## [Historical mortality warehouse](https://github.com/Jesster58/warehouse-lab)

Florence Nightingale’s Crimean War tables record three causes of death but only one estimate of army strength per month. Joining those numbers at the wrong grain triples the denominator. I built a PostgreSQL warehouse that keeps them separate and reconciles 17,982 recorded deaths across 24 months.

A Rust validator quarantines bad rows before the load. The integration tests replay the same file, apply a backdated dimension change, correct one count, and check that a rejected batch leaves the warehouse unchanged.

[Data model](https://github.com/Jesster58/warehouse-lab/blob/main/sql/schema.sql) · [Incremental load](https://github.com/Jesster58/warehouse-lab/blob/main/sql/merge.sql) · [Rust validator](https://github.com/Jesster58/rust-data-quality)

## [SQL performance lab](https://github.com/Jesster58/sql-performance-lab)

Which change matters more when selecting the latest revision per group? I compared `ROW_NUMBER` and `DISTINCT ON` over 240,000 synthetic rows. Both produced the same results. A covering index removed the sort from both plans. The lab includes the [measured plans](https://github.com/Jesster58/sql-performance-lab/tree/main/plans) and a second experiment on partition pruning.

## [PostgreSQL regression lab](https://github.com/Jesster58/postgres-regression-lab)

A paginated query returned the grand total where the fifth row should have been a subtotal. The planner had removed a self-join and treated the two sort keys as equivalent. But `CUBE` can replace either key with `NULL` independently, so both keys still matter.

I tested [the proposed fix for bug #19800](https://commitfest.postgresql.org/patch/7774/) on PostgreSQL 20devel. With self-join elimination enabled, 18 of my 24 checks returned incorrect results before the patch. All 24 passed with the patch. With the optimization disabled, both builds passed all 24 controls.

[Run the two-row SQL example](https://github.com/Jesster58/postgres-regression-lab/blob/main/subtotal-pagination.sql) · [Read the original report](https://www.postgresql.org/message-id/19800-2f4fc7fcfb9a17a1%40postgresql.org)

## Apache DataFusion · SQL semantics and regression testing

- **[Choosing a reporting day](https://github.com/apache/datafusion/pull/28788)** — I proposed documentation showing why an event at 1 a.m. on January 1 in Kolkata can land in a daily bin labeled December 31. The example compares local calendar days with UTC-aligned intervals.
- **[Filtered counts over nested aggregates](https://github.com/apache/datafusion/issues/28678#issuecomment-8097415935)** — I reduced an optimizer assertion to four lines of SQL and verified that the query failed on 56.0.0 and returned the expected `NULL` on the development build.

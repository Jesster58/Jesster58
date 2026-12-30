# Database & ETL development

I build SQL pipelines and reporting systems. I’m interested in the small details that change a result, from where a reporting day starts to how PostgreSQL sorts subtotals. I also work on developer tools and Rust bindings for Godot.

## Recent pull requests

- **[T3 Code #68986](https://github.com/pingdotgg/t3code/pull/68986)** — Keep Select All in the sidebar from highlighting the entire conversation while preserving normal text selection in editable fields.
- **[BloodQL #141](https://github.com/UrosNikolic/bloodql/pull/141)** — Prototype Teradata support for running a single `SELECT` through an existing ODBC connection. Blood calls ODBC directly and cleans up the handles.
- **[Apache DataFusion #28788](https://github.com/apache/datafusion/pull/28788)** — Show why a 1 a.m. event on January 1 in Kolkata can fall into a December 31 bucket. The SQL example compares `date_trunc` with `date_bin` for daily reporting.
- **[Godot Rust #1747](https://github.com/godot-rust/gdext/pull/1747)** — Implement `DoubleEndedIterator` for `ArrayIter` and `AnyArrayIter` so Rust code can traverse Godot arrays in reverse with `.rev()`.
- **[Godot Rust #1746](https://github.com/godot-rust/gdext/pull/1746)** — Clarify the `Gd::instance_id()` panic message and point callers to `instance_id_unchecked()` when they only need a destroyed object’s last known ID.

[All public pull requests](https://github.com/pulls?q=is%3Apr+author%3AJesster58+is%3Apublic+sort%3Acreated-desc)

## [OpenAir Atlas](https://github.com/Jesster58/openair-atlas)

How often did a county’s Air Quality Index exceed 100? [Explore the county data](https://jesster58.github.io/openair-atlas/) to see those counts alongside the number of days monitored. Rust validates EPA files, and [PostgreSQL reconciles corrections and withdrawals](https://github.com/Jesster58/openair-atlas/blob/main/sql/merge.sql) in a single transaction.

## [SQL performance lab](https://github.com/Jesster58/sql-performance-lab)

Which change matters more when selecting the latest revision per group? I compared `ROW_NUMBER` and `DISTINCT ON` over 240,000 synthetic rows. Both produced the same results. A covering index removed the sort from both plans. The lab includes the [measured plans](https://github.com/Jesster58/sql-performance-lab/tree/main/plans) and a second experiment on partition pruning.

## [PostgreSQL regression lab](https://github.com/Jesster58/postgres-regression-lab)

A paginated query returned the grand total where the fifth row should have been a subtotal. The planner had removed a self-join and treated the two sort keys as equivalent. But `CUBE` can replace either key with `NULL` independently, so both keys still matter.

I tested [the proposed fix for bug #19800](https://commitfest.postgresql.org/patch/7774/) on PostgreSQL 20devel. With self-join elimination enabled, 18 of my 24 checks returned incorrect results before the patch. All 24 passed with the patch. With the optimization disabled, both builds passed all 24 controls.

[Run the two-row SQL example](https://github.com/Jesster58/postgres-regression-lab/blob/main/subtotal-pagination.sql) · [Read the original report](https://www.postgresql.org/message-id/19800-2f4fc7fcfb9a17a1%40postgresql.org)

## Apache DataFusion regression testing

**[Filtered counts over nested aggregates](https://github.com/apache/datafusion/issues/28678#issuecomment-8097415935)** — I reduced an optimizer assertion to four lines of SQL and verified that the query failed on 56.0.0 and returned the expected `NULL` on the development build.

More projects · [Historical warehouse](https://github.com/Jesster58/warehouse-lab) · [Rust data validator](https://github.com/Jesster58/rust-data-quality)

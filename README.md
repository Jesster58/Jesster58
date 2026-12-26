# Database & ETL development

I build SQL pipelines and reporting systems. My public projects explore how to load corrections safely, preserve historical context, and catch queries that return plausible but incorrect results.

## [OpenAir Atlas](https://github.com/Jesster58/openair-atlas) · US air quality

How often did a county’s Air Quality Index exceed 100? A county with ten days of monitoring can look cleaner than one with a full year of measurements. I built OpenAir Atlas to show how much data sits behind each count.

The warehouse holds **3,648,990 daily EPA observations across 1,102 counties** from 2015 through June 1, 2026. Rust validates each annual file. PostgreSQL reconciles corrections, inserts new observations and removes withdrawn records in one transaction. PostGIS supplies Census boundaries to an R Shiny dashboard.

[Explore the public county data](https://jesster58.github.io/openair-atlas/) · [System diagram](https://github.com/Jesster58/openair-atlas#system-design) · [Snapshot merge](https://github.com/Jesster58/openair-atlas/blob/main/sql/merge.sql) · [Reporting views](https://github.com/Jesster58/openair-atlas/blob/main/sql/marts.sql) · [Dashboard code](https://github.com/Jesster58/openair-atlas/blob/main/dashboard/app.R)

**County coverage.** In 2025, 922 counties reported on at least half the days of the year. Gray counties had no data or fell below that cutoff.

![Dark mode map of 2025 days above AQI 100 by county, with the largest counts in Southern California](https://raw.githubusercontent.com/Jesster58/Jesster58/main/images/openair-map.png)

**Comparing states.** For each state, I divide the number of reported county-days above AQI 100 by all reported county-days. Each county-day counts equally, regardless of population. The chart excludes the partial 2026 data.

![Share of reported county-days above AQI 100 in California, Oregon and Washington from 2015 to 2025](https://raw.githubusercontent.com/Jesster58/Jesster58/main/images/openair-compare.png)

## [SQL performance lab](https://github.com/Jesster58/sql-performance-lab)

Which change matters more when selecting the latest revision per group? I compared `ROW_NUMBER` and `DISTINCT ON` over 240,000 synthetic rows. Both produced the same results. A covering index removed the sort from both plans. The lab includes the [measured plans](https://github.com/Jesster58/sql-performance-lab/tree/main/plans) and a second experiment on partition pruning.

## [PostgreSQL regression lab](https://github.com/Jesster58/postgres-regression-lab)

A paginated query returned the grand total where the fifth row should have been a subtotal. The planner had removed a self-join and treated the two sort keys as equivalent. But `CUBE` can replace either key with `NULL` independently, so both keys still matter.

I tested [the proposed fix for bug #19800](https://commitfest.postgresql.org/patch/7774/) on PostgreSQL 20devel. With self-join elimination enabled, 18 of my 24 checks returned incorrect results before the patch. All 24 passed with the patch. With the optimization disabled, both builds passed all 24 controls.

[Run the two-row SQL example](https://github.com/Jesster58/postgres-regression-lab/blob/main/subtotal-pagination.sql) · [Read the original report](https://www.postgresql.org/message-id/19800-2f4fc7fcfb9a17a1%40postgresql.org)

## Apache DataFusion · SQL semantics and regression testing

- **[Choosing a reporting day](https://github.com/apache/datafusion/pull/28788)** — I proposed documentation showing why an event at 1 a.m. on January 1 in Kolkata can land in a daily bin labeled December 31. The example compares local calendar days with UTC-aligned intervals.
- **[Filtered counts over nested aggregates](https://github.com/apache/datafusion/issues/28678#issuecomment-8097415935)** — I reduced an optimizer assertion to four lines of SQL and verified that the query failed on 56.0.0 and returned the expected `NULL` on the development build.

More projects · [Historical warehouse](https://github.com/Jesster58/warehouse-lab) · [Rust data validator](https://github.com/Jesster58/rust-data-quality)

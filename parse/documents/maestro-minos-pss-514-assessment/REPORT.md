# PSS 5.1.4 compatibility assessment of MAESTRO SQL

Run: 2026-12-22T05:02:26.397Z · Parser: `pss-parse-5.1.4-1` (RMCP extension 0.7.0 bundle) · Scope: every `.sql` file under `maestro-workspace` (1192 files, 1952 statements) · Elapsed: 101s

## Summary

- **847 of 1952 statements (43%) parse.** 160 of those carry non-blocking findings (all `AMBIGUOUS_COLUMN_REFERENCE`).
- **1105 statements fail.** 1060 are syntax failures and 45 are semantic failures (the SQL parsed but a lineage check raised a FATAL).
- **635 of the 1105 failing statements (57%) parse once their unsupported constructs are neutralized.** For these, PSS grammar support for the listed constructs is the only blocker.
- **Files:** 832 single-statement files and 360 multi-statement scripts. 401 files parse whole; 791 do not. Scripts fare worst because almost every script contains a `TRUNCATE ... RESTART IDENTITY`, `ANALYZE` or `CREATE INDEX` step.
- **Four constructs account for 762 of the failures:** `TRUNCATE t RESTART IDENTITY` (Postgres identity reset) (322); `trim(both x)` / `trim(leading x)` without `FROM` (valid Postgres) (227); `ANALYZE`, `VACUUM [FREEZE] ANALYZE`, `REINDEX` (111); `CREATE INDEX` with `IF NOT EXISTS`, `UNIQUE`, `USING`, or a partial `WHERE` (102).

## Method

1. **Discovery.** Every `*.sql` file in the workspace (excluding `node_modules`, `.git`, and this folder).
2. **Statement split.** A Postgres-aware lexer splits each file on `;` outside comments, quoted strings, quoted identifiers and `$$` blocks. A file with more than one statement is a **script**; otherwise a **single statement**.
3. **Marker swap (pass A, the reported verdict).** Medusa / `str.format` markers `{name}` in SQL code become PSS substitution variables `<name>`. Markers inside string literals and comments are left alone. The swap preserves length, so parser line and column map exactly to the source file.
4. **Parse.** Each whole file and each statement is sent to the parser `SCRIPT` endpoint (the only endpoint that accepts DML, `TRUNCATE` and DDL alike). Each statement is also sent to the `SQL` endpoint (the bound-query endpoint) and that verdict is recorded separately.
5. **Gating** follows the PSS 5.0.0→5.1.4 upgrade guide: **FAIL** on any `FATAL`; **FAIL_RECOVERED** on `RECOVER`/`RECOVER_INLINE` (silent clause loss); **PASS_WITH_FINDINGS** on `ERROR`/`SEVERE_WARNING`; otherwise **PASS**.
6. **Root cause and neutralize-and-reparse.** Each failure is classified from the parser's first error (token, position, rule). Where a rewrite exists that removes only that construct (for example `NOTNULL` → `IS NOT NULL`, dropping `RESTART IDENTITY`), it is applied in memory and the statement is re-parsed, repeating until it passes or hits a blocker with no rewrite. This reveals blockers hidden behind the first error. Source files are never modified.
7. **Rendered-defaults pass (attribution only).** Each statement is also parsed with markers rendered the way Medusa renders them for a tenant with no customizations. Only 3 statements fail purely because of where a `<variable>` sits; the rest fail on SQL grammar.

## Results by repository and product

| Repo / product | Files | Scripts | Files parsing | Statements | Pass | Pass w/ findings | Fail | Would parse after neutralizing |
|---|---|---|---|---|---|---|---|---|
| minos/products/aps | 516 | 51 | 170 | 600 | 160 | 68 | 372 | 479 (80%) |
| minos/products/campus | 371 | 145 | 138 | 793 | 278 | 77 | 438 | 549 (69%) |
| minos/products/esiq | 60 | 57 | 3 | 117 | 56 | 3 | 58 | 116 (99%) |
| minos/products/enrollmentiq | 56 | 2 | 25 | 58 | 24 | 3 | 31 | 52 (90%) |
| analytics_load_monitoring | 44 | 8 | 32 | 108 | 38 | 0 | 70 | 41 (38%) |
| minos/products/transfer | 27 | 0 | 23 | 27 | 18 | 5 | 4 | 26 (96%) |
| minos/products/alrinsights | 21 | 21 | 0 | 42 | 21 | 0 | 21 | 42 (100%) |
| minos/products/fao | 15 | 15 | 0 | 30 | 14 | 0 | 16 | 30 (100%) |
| pas_ad_hoc_scripts | 15 | 3 | 9 | 32 | 15 | 3 | 14 | 25 (78%) |
| minos/products/alrfao | 14 | 14 | 0 | 28 | 13 | 0 | 15 | 28 (100%) |
| minos/products/faa | 14 | 14 | 0 | 28 | 13 | 0 | 15 | 28 (100%) |
| minos/products/alrfaa | 13 | 13 | 0 | 26 | 13 | 0 | 13 | 26 (100%) |
| minos/products/ams | 10 | 10 | 0 | 20 | 10 | 0 | 10 | 20 (100%) |
| platform_analytics | 7 | 0 | 0 | 7 | 0 | 0 | 7 | 4 (57%) |
| minos | 6 | 5 | 1 | 26 | 14 | 1 | 11 | 16 (62%) |
| redash | 3 | 2 | 0 | 10 | 0 | 0 | 10 | 0 (0%) |

## Results by statement kind

| Kind | Statements | Pass | Pass w/ findings | Fail | Pass on `SQL` endpoint |
|---|---|---|---|---|---|
| `UPDATE` | 523 | 213 | 59 | 251 | 272 |
| `INSERT` | 431 | 273 | 67 | 91 | 340 |
| `TRUNCATE` | 339 | 17 | 0 | 322 | 0 |
| `CREATE` | 194 | 10 | 0 | 184 | 0 |
| `DROP` | 129 | 129 | 0 | 0 | 0 |
| `ANALYZE` | 87 | 0 | 0 | 87 | 0 |
| `TEMPLATE_SLOT` | 86 | 0 | 0 | 86 | 0 |
| `WITH` | 82 | 19 | 32 | 31 | 51 |
| `SELECT` | 39 | 22 | 2 | 15 | 24 |
| `VACUUM` | 23 | 0 | 0 | 23 | 0 |
| `DELETE` | 5 | 4 | 0 | 1 | 4 |
| `MERGE` | 4 | 0 | 0 | 4 | 0 |
| `DO` | 4 | 0 | 0 | 4 | 0 |
| `\` | 3 | 0 | 0 | 3 | 0 |
| `SET` | 1 | 0 | 0 | 1 | 0 |
| `REINDEX` | 1 | 0 | 0 | 1 | 0 |
| `(` | 1 | 0 | 0 | 1 | 0 |

`TEMPLATE_SLOT` is the aps custom-step companion file whose whole body is a `{custom_sql_*}` marker. The `SQL` endpoint column shows how many statements a bound-query service could accept today; it rejects every DDL and `TRUNCATE`.

## Root causes

"First blocker" counts each failing statement once, by the first error PSS reports. "Statements involved" counts every statement in which the construct appears as a blocker at any step. "Sole blocker" counts statements that parse once only this construct is neutralized.

| Root cause | Construct | Type | First blocker | Statements involved | Files | Sole blocker | Neutralizable | Example |
|---|---|---|---|---|---|---|---|---|
| `TRUNCATE_RESTART_IDENTITY` | `TRUNCATE t RESTART IDENTITY` (Postgres identity reset) | grammar gap | 322 | 322 | 322 | 322 | yes | `minos/products/alrfaa/transformations/insert_gdcategory.sql:1` |
| `TRIM_WITHOUT_FROM` | `trim(both x)` / `trim(leading x)` without `FROM` (valid Postgres) | grammar gap | 227 | 229 | 229 | 227 | yes | `minos/products/aps/transformations/update_aps_eabacademicyearlkp_dm_eab_academic_year_academic_year_code.sql:4` |
| `PG_MAINTENANCE_STATEMENT` | `ANALYZE`, `VACUUM [FREEZE] ANALYZE`, `REINDEX` | utility statement, no query lineage | 111 | 111 | 110 | 0 | no | `minos/products/aps/transformations/vacuum_freeze_analyze_aps_eabcourselkp.sql:1` |
| `CREATE_INDEX_VARIANT` | `CREATE INDEX` with `IF NOT EXISTS`, `UNIQUE`, `USING`, or a partial `WHERE` | grammar gap (DDL) | 102 | 102 | 45 | 0 | no | `minos/products/aps/transformations/insert_into_aps_gdfacultycoursecredit_from_sc.sql:116` |
| `MEDUSA_CUSTOM_SQL_SLOT` | aps custom-step companion file: `{custom_sql_x}` + `{custom_x} = 'true';` (default `SELECT 1=1 WHERE`) | template construct | 86 | 86 | 86 | 0 | no | `minos/products/aps/transformations/custom_insert_into_aps_gdcampus.sql:1` |
| `SNOWFLAKE_CREATE_OR_REPLACE` | Snowflake `CREATE OR REPLACE TABLE/TASK` (analytics_load_monitoring) | grammar gap (Snowflake DDL) | 60 | 60 | 2 | 0 | no | `analytics_load_monitoring/load_monitoring/load_monitoring.sql:1` |
| `SEMANTIC:UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES` | Semantic check `UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES` (SQL parsed; walker rejected it) | semantic | 15 | 24 | 24 | 0 | no | `minos/data_tests/testing_alerts_cases.sql:18` |
| `INSERT_TARGET_THEN_WITH` | `INSERT INTO t (cols) WITH cte AS (...) SELECT ...` (CTE after the insert target) | grammar gap | 23 | 23 | 22 | 9 | yes | `minos/products/alrfao/transformations/insert_gdyieldiq.sql:3` |
| `CREATE_TEMP_TABLE` | `CREATE TEMP/TEMPORARY TABLE` | grammar gap | 22 | 22 | 16 | 22 | yes | `minos/products/aps/transformations/insert_into_aps_gdfacultycoursecredit_current_and_previous_terms.sql:2` |
| `SEMANTIC:INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH` | Semantic check `INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH` (SQL parsed; walker rejected it) | semantic | 10 | 20 | 18 | 0 | no | `minos/products/aps/transformations/insert_into_ds_aps_eabfinanceaccount.sql:2` |
| `SEMANTIC:DUPLICATE_INTERFACE_COLUMNS` | Semantic check `DUPLICATE_INTERFACE_COLUMNS` (SQL parsed; walker rejected it) | semantic | 10 | 13 | 13 | 0 | no | `analytics_load_monitoring/load_monitoring/APS_insert_broken_E2E_jobs_in_dataset_jobs.sql:3` |
| `SELECT_WHERE_WITHOUT_FROM` | `SELECT ... WHERE cond` with no `FROM` (valid Postgres; used by quality-gate metrics) | grammar gap | 7 | 12 | 12 | 3 | yes | `minos/data_tests/testing_backfill_logic.sql:14` |
| `DISTINCT_ON` | `SELECT DISTINCT ON (...)` | grammar gap | 8 | 10 | 10 | 4 | yes | `minos/data_tests/testing_backfill_logic.sql:56` |
| `AGGREGATE_ORDER_BY` | Ordered aggregate `array_agg(x ORDER BY y)` | grammar gap | 3 | 8 | 8 | 3 | yes | `minos/products/aps/transformations/insert_into_ds_aps_eabfinanceaccount.sql:2` |
| `ARRAY_CONSTRUCTOR` | `ARRAY[a, b]` constructor | grammar gap | 6 | 8 | 5 | 2 | yes | `minos/data_tests/testing_new_major_logic.sql:45` |
| `AT_TIME_ZONE` | `expr AT TIME ZONE zone` | grammar gap | 7 | 8 | 8 | 2 | yes | `minos/products/campus/transformations/13_insert_gdappointments.sql:4` |
| `OTHER_SYNTAX` | Not yet classified; see token and context in statements.csv | unclassified | 1 | 8 | 8 | 0 | no | `minos/data_tests/testing_backfill_logic.sql:14` |
| `POSTFIX_NOTNULL` | Postfix `x NOTNULL` / `x ISNULL` | grammar gap | 4 | 8 | 8 | 3 | yes | `minos/products/aps/transformations/insert_into_aps_eabacademicyearlkp.sql:4` |
| `PSQL_VARIABLE` | psql variable interpolation `:'org_slug'` | client script syntax | 3 | 8 | 3 | 0 | no | `platform_analytics/resources/sql/downtime_impact_schedules_9am_1pm.sql:7` |
| `SEMANTIC:QUALIFIED_COLUMN_NOT_FOUND_IN_TABLE` | Semantic check `QUALIFIED_COLUMN_NOT_FOUND_IN_TABLE` (SQL parsed; walker rejected it) | semantic | 6 | 8 | 8 | 0 | no | `analytics_load_monitoring/load_monitoring/APS_insert_missed_records_aps_data_loads_in_dataset_jobs.sql:3` |
| `STRING_LITERAL_BACKSLASH` | String literal containing a backslash, e.g. regex `'^\d+$'` | lexer gap | 4 | 8 | 8 | 1 | yes | `minos/products/aps/transformations/insert_into_aps_eabcourselkp.sql:5` |
| `E_ESCAPE_STRING` | Postgres escape string `E'...'` | grammar gap | 6 | 7 | 3 | 6 | yes | `minos/products/campus/transformations/44_insert_gdsgstudentpoll.sql:3` |
| `JSON_OPERATOR` | JSON operators `->`, `->>`, `#>>` | grammar gap | 6 | 7 | 7 | 4 | yes | `minos/products/campus/transformations/29_02_update_gdstudents_firstterm.sql:2` |
| `VARIABLE_AS_QUALIFIER` | Substitution variable used as a schema qualifier: `<schema_name>.table` | variable placement | 7 | 7 | 7 | 3 | yes | `pas_ad_hoc_scripts/SQL/reset_sequences.sql:1` |
| `AGGREGATE_FILTER` | Aggregate `FILTER (WHERE ...)` | grammar gap | 3 | 6 | 6 | 1 | yes | `minos/data_tests/testing_new_major_logic.sql:45` |
| `SEMANTIC:QUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIAS` | Semantic check `QUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIAS` (SQL parsed; walker rejected it) | semantic | 4 | 5 | 3 | 0 | no | `minos/data_tests/testing_alerts_cases.sql:303` |
| `AGGREGATE_DISTINCT` | `string_agg(DISTINCT ...)` and similar | grammar gap | 4 | 4 | 4 | 3 | yes | `minos/products/aps/transformations/insert_into_aps_gdcourse.sql:4` |
| `ARRAY_TYPE_CAST` | Array type cast `::text[]` | grammar gap | 0 | 4 | 1 | 0 | yes | `redash/utils/sync_managed_groups.sql:60` |
| `KEYWORD_AS_IDENTIFIER` | Keyword used as a column or alias name (`hour`) | grammar gap | 4 | 4 | 4 | 3 | yes | `minos/products/campus/transformations/46_insert_gdsgcoursesection.sql:3` |
| `MERGE_STATEMENT` | `MERGE INTO ... USING ...` (Snowflake) | grammar gap | 4 | 4 | 4 | 0 | no | `analytics_load_monitoring/load_monitoring/pretransform_insert_into_dataset_member.sql:5` |
| `PG_DO_BLOCK` | `DO $$ ... $$` anonymous PL/pgSQL block | procedural code | 4 | 4 | 4 | 0 | no | `minos/products/campus/transformations/union_fd_adb_delete_eabstudentgraduationevent.sql:2` |
| `SUBSTRING_FROM` | `SUBSTRING(x FROM pattern)` | grammar gap | 2 | 4 | 4 | 2 | yes | `minos/products/aps/transformations/insert_into_aps_configdatamappinglkp.sql:3` |
| `CTE_COLUMN_LIST` | CTE column list `name(a, b) AS (...)` | grammar gap | 0 | 3 | 3 | 0 | yes | `minos/products/aps/transformations/insert_into_ds_aps_eabfinanceaccount.sql:2` |
| `CTE_INSIDE_SUBQUERY` | `WITH` inside a subquery: `FROM (WITH ... SELECT ...)` | grammar gap | 3 | 3 | 3 | 0 | no | `minos/products/aps/transformations/update_aps_eabprogramlkp_is_active.sql:3` |
| `PSQL_META_COMMAND` | psql meta-command `\set ...` | client script syntax | 3 | 3 | 3 | 0 | no | `redash/utils/sync_default_group_permissions.sql:30` |
| `WITHIN_GROUP_LISTAGG` | `listagg(...) WITHIN GROUP (ORDER BY ...)` | grammar gap | 3 | 3 | 3 | 3 | yes | `analytics_load_monitoring/load_monitoring/APS_update_success_bundle_status_for_missed_panto_loads_in_dataset_jobs.sql:3` |
| `WITH_RECURSIVE` | `WITH RECURSIVE` | grammar gap | 3 | 3 | 3 | 0 | yes | `minos/products/aps/transformations/insert_into_ds_aps_eabfinanceaccount.sql:2` |
| `EMPTY_IN_LIST` | Empty `IN ()` left for manual completion (not valid Postgres) | invalid source SQL | 2 | 2 | 2 | 0 | no | `pas_ad_hoc_scripts/release_scripts/aps_r3/APS_R3_TempMappingUpdate.sql:259` |
| `INVALID_SQL_HASH_COMMENT` | `#` used as a comment (not valid Postgres) | invalid source SQL | 2 | 2 | 2 | 0 | no | `pas_ad_hoc_scripts/release_scripts/aps_r3/APS_R3_TempMappingUpdate.sql:205` |
| `NAMED_ARGUMENT` | Named function argument `make_interval(months => n)` | grammar gap | 0 | 2 | 2 | 0 | yes | `minos/products/campus/transformations/dev_stage_pre_scoring_insert_eabscorefilterstudent.sql:5` |
| `VARIABLE_IN_QUALIFIED_NAME` | Substitution variable used as the table part of a qualified name: `schema.<table>` | variable placement | 0 | 2 | 2 | 0 | no | `pas_ad_hoc_scripts/SQL/reset_sequences.sql:1` |
| `ARRAY_SUBQUERY` | `ARRAY(SELECT ...)` constructor | grammar gap | 0 | 1 | 1 | 0 | yes | `minos/products/campus/transformations/ir_insert_gdstudentmajorchangebyterm.sql:22` |
| `BOOLEAN_IS_TRUE` | `expr IS TRUE` after a cast | grammar gap | 0 | 1 | 1 | 0 | yes | `minos/products/campus/transformations/41_insert_gdsgstudentactivity_oneclickregistration.sql:1` |
| `CAST_IN_VALUES` | Cast inside `VALUES` rows: `('2018-05-20'::timestamp)` | grammar gap | 1 | 1 | 1 | 0 | yes | `minos/data_tests/testing_alerts_cases.sql:18` |
| `CONCAT_MIXED_WITH_ARITHMETIC` | `a \|\| b::int + 1` (unparenthesized `+` after `\|\|`) | grammar gap | 1 | 1 | 1 | 0 | no | `minos/products/aps/transformations/update_aps_gdterm_predictive_ind.sql:1` |
| `LIKE_ALL_ANY_ARRAY` | `NOT LIKE ALL (ARRAY[...])` | grammar gap | 1 | 1 | 1 | 0 | yes | `minos/products/aps/transformations/insert_into_quality_gates_ruleresult_data_decrease_and_mismtach.sql:4` |
| `NEGATIVE_LITERAL_IN_VALUES` | Negative number in `VALUES`: `VALUES (-1, ...)` | grammar gap | 1 | 1 | 1 | 1 | yes | `minos/products/campus/transformations/11_1_insert_gdstaff.sql:50` |
| `ORDER_BY_IS_NULL` | `ORDER BY x IS NULL` (boolean sort key, e.g. in a window) | grammar gap | 0 | 1 | 1 | 0 | yes | `minos/data_tests/testing_backfill_logic.sql:56` |
| `PARENTHESIZED_JOIN` | Parenthesized join tree `FROM (a JOIN b ON ...)` | grammar gap | 1 | 1 | 1 | 0 | yes | `minos/products/campus/transformations/rm_insert_riskmodelstd.sql:1` |
| `SET_SESSION` | `SET search_path ...` | utility statement | 1 | 1 | 1 | 0 | no | `minos/data_tests/validate_the_all_withdrawn.sql:13` |
| `SNOWFLAKE_VARIANT_PATH` | Snowflake variant path `document:job_id` | grammar gap | 1 | 1 | 1 | 0 | no | `analytics_load_monitoring/load_monitoring/pretransform_insert_into_pa_status_service_transformed.sql:5` |
| `STRING_AGG_AS_WINDOW` | `string_agg(x, ';') OVER (...)` | grammar gap | 0 | 1 | 1 | 0 | no | `minos/products/campus/transformations/ir_insert_gdstudents.sql:4` |
| `UNEXPECTED_EOF` | Statement ends early (incomplete scratch query) | invalid source SQL | 1 | 1 | 1 | 0 | no | `minos/data_tests/testing_new_major_logic.sql:986` |

## Semantic failures (SQL parsed, lineage check failed)

These are worth reading as possible defects in the SQL itself, not parser gaps.

| Location | Code | Message |
|---|---|---|
| `analytics_load_monitoring/load_monitoring/APS_insert_broken_E2E_jobs_in_dataset_jobs.sql:16` | DUPLICATE_INTERFACE_COLUMNS | Statement 1 (l:16): Duplicate interface columns defined: job_id at (l:16 c:7) and job_id at (l:19 c:7). |
| `analytics_load_monitoring/load_monitoring/APS_insert_missed_records_aps_data_loads_in_dataset_jobs.sql:23` | QUALIFIED_COLUMN_NOT_FOUND_IN_TABLE | Statement 1 (l:23): Source Table not found for Column 'bundle_id' at (l:23 c:52). No alias or table called 'a'. |
| `minos/data_tests/testing_alerts_cases.sql:327` | QUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIAS | Statement 1 (l:30): Qualified column 'academic_end_dt' at (l:30 c:85) was not found in output interface of query alias 'term_boundaries'. |
| `minos/data_tests/testing_alerts_cases.sql:372` | QUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIAS | Statement 1 (l:29): Qualified column 'academic_end_dt' at (l:29 c:90) was not found in output interface of query alias 'term_boundaries'. |
| `minos/data_tests/testing_alerts_cases.sql:417` | QUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIAS | Statement 1 (l:29): Qualified column 'academic_end_dt' at (l:29 c:90) was not found in output interface of query alias 'term_boundaries'. |
| `minos/data_tests/validate_sspm_forward_fill_lifetime_credits_at_inst.sql:25` | UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES | Statement 1 (l:8): Unqualified column 'academic_start_dt' at (l:8 c:17) was not found in output interface of any visible query alias [insert_eabscorefilterstudentinfo]. |
| `minos/products/aps/transformations/insert_into_aps_configcoursecrosswalklkp.sql:32` | DUPLICATE_INTERFACE_COLUMNS | Statement 1 (l:32): Duplicate interface columns defined: lkp2.description at (l:32 c:21) and lkp3.description at (l:35 c:21). |
| `minos/products/aps/transformations/insert_into_aps_eabprogramlkp.sql:82` | UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES | Statement 1 (l:80): Unqualified column 'key' at (l:80 c:37) was not found in output interface of any visible query alias [pla]. |
| `minos/products/aps/transformations/insert_into_aps_gd_benchmarkcohort.sql:9` | QUALIFIED_COLUMN_NOT_FOUND_IN_TABLE | Statement 1 (l:8): Source Table not found for Column 'name' at (l:8 c:52). No alias or table called 'app_benchmarking_cohort'. |
| `minos/products/aps/transformations/insert_into_aps_gdbenchmarkinstitutions.sql:8` | QUALIFIED_COLUMN_NOT_FOUND_IN_TABLE | Statement 1 (l:7): Source Table not found for Column 'member_id' at (l:7 c:61). No alias or table called 'app_benchmarking_cohort_members'. |
| `minos/products/aps/transformations/insert_into_aps_gdfacultycoursecredit_from_sc.sql:63` | DUPLICATE_INTERFACE_COLUMNS | Statement 1 (l:63): Duplicate interface columns defined: course_type_code at (l:63 c:16) and course_type_code at (l:64 c:16). |
| `minos/products/aps/transformations/insert_into_aps_gdmembercohortselection.sql:10` | QUALIFIED_COLUMN_NOT_FOUND_IN_TABLE | Statement 1 (l:9): Source Table not found for Column 'name' at (l:9 c:39). No alias or table called 'app_benchmarking_cohort'. |
| `minos/products/aps/transformations/insert_into_ds_aps_eabterm.sql:36` | QUALIFIED_COLUMN_NOT_FOUND_IN_TABLE | Statement 1 (l:36): Source Table not found for Column 'term_id' at (l:36 c:48). No alias or table called 'aps_gdterm'. |
| `minos/products/aps/transformations/update_aps_gdfacultycoursecredit_calculated_master_course_ind.sql:23` | UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES | Statement 1 (l:23): Unqualified column 'attempted_credits' at (l:23 c:32) was not found in output interface of any visible query alias [agg_metrics]. |
| `minos/products/aps/transformations/update_aps_gdfacultycoursecredit_member_master_course_ind.sql:23` | UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES | Statement 1 (l:23): Unqualified column 'attempted_credits' at (l:23 c:32) was not found in output interface of any visible query alias [agg_metrics]. |
| `minos/products/aps/transformations/update_aps_gdstudentprogrambyterm_2_year_grad_ind.sql:27` | UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES | Statement 1 (l:27): Unqualified column 'term_rank' at (l:27 c:17) was not found in output interface of any visible query alias [progs]. |
| `minos/products/aps/transformations/update_aps_gdstudentprogrambyterm_4_year_grad_ind.sql:24` | UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES | Statement 1 (l:24): Unqualified column 'term_rank' at (l:24 c:17) was not found in output interface of any visible query alias [progs]. |
| `minos/products/campus/transformations/01_01_insert_gdterm.sql:21` | DUPLICATE_INTERFACE_COLUMNS | Statement 1 (l:20): Duplicate interface columns defined: academic_period_desc at (l:20 c:12) and academic_period_desc at (l:28 c:12). |
| `minos/products/campus/transformations/01_02_insert_gdterm.sql:1` | INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH | Statement 1 (l:1): Insert Mismatch: Target has 14 columns, Source has 1 columns, (l:1 c:28) |
| `minos/products/campus/transformations/01_03_insert_gdterm.sql:14` | DUPLICATE_INTERFACE_COLUMNS | Statement 1 (l:14): Duplicate interface columns defined: name at (l:14 c:7) and name at (l:18 c:7). |
| `minos/products/campus/transformations/02_insert_gdstudent.sql:5` | INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH | Statement 1 (l:2): Insert Mismatch: Target has 21 columns, Source has 2 columns, (l:2 c:32) |
| `minos/products/campus/transformations/02_insert_gdstudent.sql:75` | INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH | Statement 1 (l:3): Insert Mismatch: Target has 21 columns, Source has 7 columns, (l:3 c:32) |
| `minos/products/campus/transformations/02_insert_gdstudent.sql:145` | INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH | Statement 1 (l:3): Insert Mismatch: Target has 21 columns, Source has 1 columns, (l:3 c:32) |
| `minos/products/campus/transformations/05_3_updategdstudentsbyterm_termrank.sql:` | QUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIAS | Qualified column 'term_id' at (l:null c:null) was not found in output interface of query alias 'student_never_registered'. |
| `minos/products/campus/transformations/26_insert_gdstudentbyterm_graduationkey.sql:2` | INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH | Statement 1 (l:2): Insert Mismatch: Target has 38 columns, Source has 2 columns, (l:2 c:0) |
| `minos/products/campus/transformations/29_01_insert_gdsgfirstterm.sql:13` | DUPLICATE_INTERFACE_COLUMNS | Statement 1 (l:12): Duplicate interface columns defined: c.term_id at (l:12 c:9) and a.term_id at (l:16 c:9). |
| `minos/products/campus/transformations/48_insert_gdsgstudentplanalert_courseoutoforder.sql:21` | DUPLICATE_INTERFACE_COLUMNS | Statement 1 (l:21): Duplicate interface columns defined: c.term_id at (l:21 c:8) and a.term_id at (l:25 c:8). |
| `minos/products/campus/transformations/58_insert_gdappointmentstatusfilter.sql:5` | UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES | Statement 1 (l:5): Unqualified column 'column1' at (l:5 c:7) was not found in output interface of any visible query alias [status]. |
| `minos/products/campus/transformations/59_insert_gdbooleanfilter.sql:5` | UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES | Statement 1 (l:5): Unqualified column 'column1' at (l:5 c:7) was not found in output interface of any visible query alias [filter]. |
| `minos/products/campus/transformations/66_insert_gdgraduationlookup.sql:5` | UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES | Statement 1 (l:5): Unqualified column 'column1' at (l:5 c:7) was not found in output interface of any visible query alias [grad]. |
| `minos/products/campus/transformations/85_2_insert_gdstudentbyterm_survey.sql:36` | DUPLICATE_INTERFACE_COLUMNS | Statement 1 (l:36): Duplicate interface columns defined: a.student_nk at (l:36 c:18) and a.student_nk at (l:37 c:18). |
| `minos/products/campus/transformations/91_update_quality_gates_finalresult.sql:42` | UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES | Statement 1 (l:42): Unqualified column 'group_name' at (l:42 c:33) was not found in output interface of any visible query alias [a]. |
| `minos/products/campus/transformations/dev_stage_pre_scoring_insert_eabscorestudenthash.sql:2` | INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH | Statement 1 (l:2): Insert Mismatch: Target has 6 columns, Source has 18 columns, (l:2 c:0) |
| `minos/products/campus/transformations/ir_insert_adb_eabregistrationmaplkp.sql:12` | DUPLICATE_INTERFACE_COLUMNS | Statement 1 (l:9): Duplicate interface columns defined: registered_ind at (l:9 c:16) and registered_ind at (l:11 c:16). |
| `minos/products/campus/transformations/ir_insert_eabgrademaplkp.sql:9` | UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES | Statement 1 (l:6): Unqualified column 'column1' at (l:6 c:11) was not found in output interface of any visible query alias [grade]. |
| `minos/products/campus/transformations/ir_insert_gdstudentbycourse.sql:94` | UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES | Statement 1 (l:77): Unqualified column 'transfer_course_ind' at (l:77 c:41) was not found in output interface of any visible query alias [course_term_ref]. |
| `minos/products/campus/transformations/ir_insert_gdstudentmajorbyterm_EverEnrolled.sql:65` | DUPLICATE_INTERFACE_COLUMNS | Statement 1 (l:65): Duplicate interface columns defined: adb_gdstudentmajorbyterm.college_name at (l:65 c:41) and ever_enrolled.college_name at (l:80 c:30). |
| `minos/products/campus/transformations/ir_update_eabgrademaplkp.sql:8` | UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES | Statement 1 (l:8): Unqualified column 'column1' at (l:8 c:11) was not found in output interface of any visible query alias [grade]. |
| `minos/products/campus/transformations/pre_scoring_insert_eabscorestudenthash.sql:2` | INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH | Statement 1 (l:2): Insert Mismatch: Target has 6 columns, Source has 18 columns, (l:2 c:0) |
| `minos/products/campus/transformations/rm_insert_riskmodelstdprogresstermtmp.sql:4` | INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH | Statement 1 (l:4): Insert Mismatch: Target has 15 columns, Source has 13 columns, (l:4 c:0) |
| `minos/products/campus/transformations/union_fd_adb_insert_eabstudentgraduationevent.sql:30` | QUALIFIED_COLUMN_NOT_FOUND_IN_TABLE | Statement 1 (l:30): Source Table not found for Column 'term_id' at (l:30 c:23). No alias or table called 'intake'. |
| `minos/products/campus/transformations/union_fd_adb_insert_into_unionstudentgraduationevent_adb_fd.sql:53` | UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES | Statement 1 (l:53): Unqualified column 'FDGradTermstartdate' at (l:53 c:16) was not found in output interface of any visible query alias [Adbdata, FoundationData]. |
| `minos/products/campus/transformations/union_fd_adb_update_quality_gates_finalresult.sql:42` | UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES | Statement 1 (l:42): Unqualified column 'group_name' at (l:42 c:24) was not found in output interface of any visible query alias [a]. |
| `minos/products/enrollmentiq/transformations/insert_gdcustomfiltername.sql:1` | INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH | Statement 1 (l:1): Insert Mismatch: Target has 4 columns, Source has 2 columns, (l:1 c:47) |
| `minos/products/esiq/transformations/insert_gdcustomfiltername.sql:3` | INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH | Statement 1 (l:3): Insert Mismatch: Target has 4 columns, Source has 2 columns, (l:3 c:4) |

## Remaining blockers after neutralizing

| Blocker | Construct | Statements |
|---|---|---|
| `PG_MAINTENANCE_STATEMENT` | `ANALYZE`, `VACUUM [FREEZE] ANALYZE`, `REINDEX` | 111 |
| `CREATE_INDEX_VARIANT` | `CREATE INDEX` with `IF NOT EXISTS`, `UNIQUE`, `USING`, or a partial `WHERE` | 102 |
| `MEDUSA_CUSTOM_SQL_SLOT` | aps custom-step companion file: `{custom_sql_x}` + `{custom_x} = 'true';` (default `SELECT 1=1 WHERE`) | 86 |
| `SNOWFLAKE_CREATE_OR_REPLACE` | Snowflake `CREATE OR REPLACE TABLE/TASK` (analytics_load_monitoring) | 60 |
| `SEMANTIC:UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES` | Semantic check `UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES` (SQL parsed; walker rejected it) | 24 |
| `SEMANTIC:INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH` | Semantic check `INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH` (SQL parsed; walker rejected it) | 20 |
| `SEMANTIC:DUPLICATE_INTERFACE_COLUMNS` | Semantic check `DUPLICATE_INTERFACE_COLUMNS` (SQL parsed; walker rejected it) | 13 |
| `SEMANTIC:QUALIFIED_COLUMN_NOT_FOUND_IN_TABLE` | Semantic check `QUALIFIED_COLUMN_NOT_FOUND_IN_TABLE` (SQL parsed; walker rejected it) | 8 |
| `OTHER_SYNTAX` | Not yet classified; see token and context in statements.csv | 8 |
| `PSQL_VARIABLE` | psql variable interpolation `:'org_slug'` | 8 |
| `SEMANTIC:QUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIAS` | Semantic check `QUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIAS` (SQL parsed; walker rejected it) | 5 |
| `MERGE_STATEMENT` | `MERGE INTO ... USING ...` (Snowflake) | 4 |
| `PG_DO_BLOCK` | `DO $$ ... $$` anonymous PL/pgSQL block | 4 |
| `CTE_INSIDE_SUBQUERY` | `WITH` inside a subquery: `FROM (WITH ... SELECT ...)` | 3 |
| `PSQL_META_COMMAND` | psql meta-command `\set ...` | 3 |
| `VARIABLE_IN_QUALIFIED_NAME` | Substitution variable used as the table part of a qualified name: `schema.<table>` | 2 |
| `INVALID_SQL_HASH_COMMENT` | `#` used as a comment (not valid Postgres) | 2 |
| `EMPTY_IN_LIST` | Empty `IN ()` left for manual completion (not valid Postgres) | 2 |
| `SNOWFLAKE_VARIANT_PATH` | Snowflake variant path `document:job_id` | 1 |
| `UNEXPECTED_EOF` | Statement ends early (incomplete scratch query) | 1 |
| `SET_SESSION` | `SET search_path ...` | 1 |
| `CONCAT_MIXED_WITH_ARITHMETIC` | `a \|\| b::int + 1` (unparenthesized `+` after `\|\|`) | 1 |
| `STRING_AGG_AS_WINDOW` | `string_agg(x, ';') OVER (...)` | 1 |

Unclassified residuals (the parser error does not reproduce in isolation, or the source is an incomplete scratch query):

| Statement | Chain | Token | Context |
|---|---|---|---|
| `minos/data_tests/testing_backfill_logic.sql:14` | SELECT_WHERE_WITHOUT_FROM > OTHER_SYNTAX | `FROM` | FROM |
| `minos/data_tests/testing_new_major_logic.sql:45` | DISTINCT_ON > ARRAY_CONSTRUCTOR > AGGREGATE_FILTER > OTHER_SYNTAX | `FROM` | FROM adb_unionstudent |
| `minos/data_tests/testing_new_major_logic.sql:986` | UNEXPECTED_EOF | `<EOF>` | <EOF> |
| `minos/products/campus/transformations/ir_insert_gdstudentmajorbyterm_null_majors_with_grad_majors.sql:5` | OTHER_SYNTAX | `FROM` | FROM adb_unionstudent |
| `minos/products/campus/transformations/ir_insert_gdstudentmajorbyterm_with_grad_majors.sql:35` | INSERT_TARGET_THEN_WITH > DISTINCT_ON > ARRAY_CONSTRUCTOR > AGGREGATE_FILTER > OTHER_SYNTAX | `FROM` | FROM adb_unionstudent |
| `minos/products/campus/transformations/ir_insert_quality_gates_metric.sql:3` | INSERT_TARGET_THEN_WITH > SELECT_WHERE_WITHOUT_FROM > OTHER_SYNTAX | `)` | ) |
| `minos/products/campus/transformations/rm_insert_riskmodelstd.sql:1` | PARENTHESIZED_JOIN > OTHER_SYNTAX | `INNER` | INNER JOIN adb_unionstudent USING (student_id)) |
| `minos/products/campus/transformations/union_fd_adb_insert_quality_gates_metric.sql:2` | INSERT_TARGET_THEN_WITH > SELECT_WHERE_WITHOUT_FROM > OTHER_SYNTAX | `)` | ) |
| `minos/products/campus/transformations/union_fd_adb_insert_quality_gates_metric_mismatch.sql:2` | INSERT_TARGET_THEN_WITH > SELECT_WHERE_WITHOUT_FROM > OTHER_SYNTAX | `)` | ) |

## Variable placement (bit markers)

3 statements fail only because of where a `<variable>` sits (they parse with defaults rendered). All three are `FROM <schema_name>.table` in the platform_analytics benchmarking push templates; PSS has no form for a variable as a name qualifier. The same placement also appears in 4 more statements (the other two benchmarking templates and the two `reset_sequences.sql` scripts), which have further SQL blockers as well. The 86 Medusa custom-step slots fail in both passes (the rendered default `SELECT 1=1 WHERE ...` hits the no-`FROM` gap). Per your instruction the bit substitutions themselves were not assessed further.

## Files in this report

| File | Grain | Use |
|---|---|---|
| `files.csv` | one row per `.sql` file | Folder and file location, product, manifest transformation, script vs single statement, whole-file verdict, statement pass/fail counts, root causes |
| `statements.csv` | one row per statement | Start/end line, statement kind, verdict, failure type, first diagnostic (code, line, column, token, message), `SQL`-endpoint verdict, rendered-defaults verdict, root cause, blocker chain, residual blocker with token and context |
| `diagnostics.csv` | one row per parser message | Every message for each statement that did not pass cleanly, with severity, code, file line and column, token, parser rule, syntax class and context snippet |
| `raw_diagnostics.jsonl` | one line per file | Full parser message arrays for the whole-file and per-statement parses |
| `run_meta.json` | run | Parser JAR, counts, timing |

4427 diagnostic rows were collected in total.

To reproduce: `node pss_assessment/run_assessment.js && python3 pss_assessment/build_report.py` (about 100 seconds).

## Caveats

- PSS stops semantic analysis after the first syntax error, so a statement's full list of problems is only visible through the neutralize-and-reparse chain. Rewrites are approximations for parsing, not semantically equivalent SQL.
- Root-cause labels come from heuristics over the parser's first error; the token, line and message columns are the ground truth.
- The statement splitter is not the parser's. Whole-file `SCRIPT` verdicts are recorded alongside, and the two agree on every file's pass/fail.
- analytics_load_monitoring and parts of platform_analytics are Snowflake SQL, and redash/utils are psql scripts; their failures are expected and are not Postgres gaps.

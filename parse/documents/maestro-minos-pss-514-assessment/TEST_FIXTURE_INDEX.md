# MAESTRO fleet — regression fixture index

Use with **Entry 19** in [`sql-grammar-5.1.5-workplan.md`](../sql-grammar-5.1.5-workplan.md). Each row is one **canonical** SQL file vendored under `examples/by-first-blocker/<LABEL>/` (full fleet counts in `_summary.txt`).

Suggested Java classes are **v0** placeholders — split or merge when implementing.

| Blocker label | Fleet failing stmts | Suggested test class | Canonical fixture |
|---------------|--------------------:|----------------------|-------------------|
| `AGGREGATE_DISTINCT` | 4 | `SqlEventWalkerMaestroFleetAggregateSignaturesV0Test` | [01-insert_into_aps_gdcourse.sql](./examples/by-first-blocker/AGGREGATE_DISTINCT/01-insert_into_aps_gdcourse.sql) |
| `AGGREGATE_FILTER` | 3 | `SqlEventWalkerMaestroFleetAggregateSignaturesV0Test` | [01-validate_the_all_withdrawn.sql](./examples/by-first-blocker/AGGREGATE_FILTER/01-validate_the_all_withdrawn.sql) |
| `AGGREGATE_ORDER_BY` | 3 | `SqlEventWalkerMaestroFleetAggregateSignaturesV0Test` | [01-update_ds_aps_eabdepartment_department_code.sql](./examples/by-first-blocker/AGGREGATE_ORDER_BY/01-update_ds_aps_eabdepartment_department_code.sql) |
| `ARRAY_CONSTRUCTOR` | 6 | `SqlEventWalkerMaestroFleetPostgresQueryV0Test` | [01-ir_insert_gdstudentmajorbyterm_MultipleMajor.sql](./examples/by-first-blocker/ARRAY_CONSTRUCTOR/01-ir_insert_gdstudentmajorbyterm_MultipleMajor.sql) |
| `AT_TIME_ZONE` | 7 | `SqlEventWalkerMaestroFleetPostgresQueryV0Test` | [01-13_insert_gdappointments.sql](./examples/by-first-blocker/AT_TIME_ZONE/01-13_insert_gdappointments.sql) |
| `CAST_IN_VALUES` | 1 | `SqlEventWalkerMaestroFleetPostgresQueryV0Test` | [01-testing_alerts_cases.sql](./examples/by-first-blocker/CAST_IN_VALUES/01-testing_alerts_cases.sql) |
| `CONCAT_MIXED_WITH_ARITHMETIC` | 1 | `SqlEventWalkerMaestroFleetPostgresQueryV0Test` | [01-update_aps_gdterm_predictive_ind.sql](./examples/by-first-blocker/CONCAT_MIXED_WITH_ARITHMETIC/01-update_aps_gdterm_predictive_ind.sql) |
| `CREATE_INDEX_VARIANT` | 102 | `SqlEventWalkerMaestroFleetPostgresDdlV0Test` | [01-insert_into_aps_gdfacultycoursecredit_from_sc.sql](./examples/by-first-blocker/CREATE_INDEX_VARIANT/01-insert_into_aps_gdfacultycoursecredit_from_sc.sql) |
| `CREATE_TEMP_TABLE` | 22 | `SqlEventWalkerMaestroFleetPostgresDdlV0Test` | [01-insert_into_aps_gdfacultycoursecredit_current_and_previous_terms.sql](./examples/by-first-blocker/CREATE_TEMP_TABLE/01-insert_into_aps_gdfacultycoursecredit_current_and_previous_terms.sql) |
| `CTE_INSIDE_SUBQUERY` | 3 | `SqlEventWalkerMaestroFleetPostgresQueryV0Test` | [01-update_aps_eabprogramlkp_is_active.sql](./examples/by-first-blocker/CTE_INSIDE_SUBQUERY/01-update_aps_eabprogramlkp_is_active.sql) |
| `DISTINCT_ON` | 8 | `SqlEventWalkerMaestroFleetPostgresQueryV0Test` | [01-testing_backfill_logic.sql](./examples/by-first-blocker/DISTINCT_ON/01-testing_backfill_logic.sql) |
| `EMPTY_IN_LIST` | 2 | `(no parser grammar test — author/out of scope)` | [01-APS_R3_TempMappingUpdate.sql](./examples/by-first-blocker/EMPTY_IN_LIST/01-APS_R3_TempMappingUpdate.sql) |
| `E_ESCAPE_STRING` | 6 | `SqlEventWalkerMaestroFleetStringLiteralV0Test` | [01-APS_R3_TempMappingUpdate.sql](./examples/by-first-blocker/E_ESCAPE_STRING/01-APS_R3_TempMappingUpdate.sql) |
| `INSERT_TARGET_THEN_WITH` | 23 | `SqlEventWalkerMaestroFleetPostgresInsertSourceV0Test` | [01-insert_gdyieldiq.sql](./examples/by-first-blocker/INSERT_TARGET_THEN_WITH/01-insert_gdyieldiq.sql) |
| `INVALID_SQL_HASH_COMMENT` | 2 | `(no parser grammar test — author/out of scope)` | [01-APS_R3_TempMappingUpdate.sql](./examples/by-first-blocker/INVALID_SQL_HASH_COMMENT/01-APS_R3_TempMappingUpdate.sql) |
| `JSON_OPERATOR` | 6 | `SqlEventWalkerMaestroFleetPostgresQueryV0Test` | [01-29_02_update_gdstudents_firstterm.sql](./examples/by-first-blocker/JSON_OPERATOR/01-29_02_update_gdstudents_firstterm.sql) |
| `KEYWORD_AS_IDENTIFIER` | 4 | `SqlEventWalkerMaestroFleetPostgresQueryV0Test` | [01-46_insert_gdsgcoursesection.sql](./examples/by-first-blocker/KEYWORD_AS_IDENTIFIER/01-46_insert_gdsgcoursesection.sql) |
| `LIKE_ALL_ANY_ARRAY` | 1 | `SqlEventWalkerMaestroFleetPostgresQueryV0Test` | [01-insert_into_quality_gates_ruleresult_data_decrease_and_mismtach.sql](./examples/by-first-blocker/LIKE_ALL_ANY_ARRAY/01-insert_into_quality_gates_ruleresult_data_decrease_and_mismtach.sql) |
| `MEDUSA_CUSTOM_SQL_SLOT` | 86 | `(no parser grammar test — author/out of scope)` | [01-custom_insert_into_aps_gdcampus.sql](./examples/by-first-blocker/MEDUSA_CUSTOM_SQL_SLOT/01-custom_insert_into_aps_gdcampus.sql) |
| `MERGE_STATEMENT` | 4 | `SqlEventWalkerMaestroFleetSnowflakeDmlV0Test` | [01-pretransform_insert_into_dataset_member.sql](./examples/by-first-blocker/MERGE_STATEMENT/01-pretransform_insert_into_dataset_member.sql) |
| `NEGATIVE_LITERAL_IN_VALUES` | 1 | `SqlEventWalkerMaestroFleetPostgresQueryV0Test` | [01-11_1_insert_gdstaff.sql](./examples/by-first-blocker/NEGATIVE_LITERAL_IN_VALUES/01-11_1_insert_gdstaff.sql) |
| `OTHER_SYNTAX` | 1 | `(no parser grammar test — author/out of scope)` | [01-ir_insert_gdstudentmajorbyterm_null_majors_with_grad_majors.sql](./examples/by-first-blocker/OTHER_SYNTAX/01-ir_insert_gdstudentmajorbyterm_null_majors_with_grad_majors.sql) |
| `PARENTHESIZED_JOIN` | 1 | `SqlEventWalkerMaestroFleetPostgresQueryV0Test` | [01-rm_insert_riskmodelstd.sql](./examples/by-first-blocker/PARENTHESIZED_JOIN/01-rm_insert_riskmodelstd.sql) |
| `PG_DO_BLOCK` | 4 | `(no parser grammar test — author/out of scope)` | [01-union_fd_adb_delete_eabstudentgraduationevent.sql](./examples/by-first-blocker/PG_DO_BLOCK/01-union_fd_adb_delete_eabstudentgraduationevent.sql) |
| `PG_MAINTENANCE_STATEMENT` | 111 | `(no parser grammar test — author/out of scope)` | [01-vacuum_freeze_analyze_aps_eabcourselkp.sql](./examples/by-first-blocker/PG_MAINTENANCE_STATEMENT/01-vacuum_freeze_analyze_aps_eabcourselkp.sql) |
| `POSTFIX_NOTNULL` | 4 | `SqlEventWalkerMaestroFleetPostgresQueryV0Test` | [01-insert_into_aps_eabacademicyearlkp.sql](./examples/by-first-blocker/POSTFIX_NOTNULL/01-insert_into_aps_eabacademicyearlkp.sql) |
| `PSQL_META_COMMAND` | 3 | `(no parser grammar test — author/out of scope)` | [01-sync_default_group_permissions.sql](./examples/by-first-blocker/PSQL_META_COMMAND/01-sync_default_group_permissions.sql) |
| `PSQL_VARIABLE` | 3 | `(no parser grammar test — author/out of scope)` | [01-sync_default_group_permissions.sql](./examples/by-first-blocker/PSQL_VARIABLE/01-sync_default_group_permissions.sql) |
| `SELECT_WHERE_WITHOUT_FROM` | 7 | `SqlEventWalkerMaestroFleetPostgresQueryV0Test` | [01-testing_backfill_logic.sql](./examples/by-first-blocker/SELECT_WHERE_WITHOUT_FROM/01-testing_backfill_logic.sql) |
| `SEMANTIC_DUPLICATE_INTERFACE_COLUMNS` | 10 | `(no parser grammar test — author/out of scope)` | [01-APS_insert_broken_E2E_jobs_in_dataset_jobs.sql](./examples/by-first-blocker/SEMANTIC_DUPLICATE_INTERFACE_COLUMNS/01-APS_insert_broken_E2E_jobs_in_dataset_jobs.sql) |
| `SEMANTIC_INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH` | 10 | `(no parser grammar test — author/out of scope)` | [01-01_02_insert_gdterm.sql](./examples/by-first-blocker/SEMANTIC_INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH/01-01_02_insert_gdterm.sql) |
| `SEMANTIC_QUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIAS` | 4 | `(no parser grammar test — author/out of scope)` | [01-testing_alerts_cases.sql](./examples/by-first-blocker/SEMANTIC_QUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIAS/01-testing_alerts_cases.sql) |
| `SEMANTIC_QUALIFIED_COLUMN_NOT_FOUND_IN_TABLE` | 6 | `(no parser grammar test — author/out of scope)` | [01-APS_insert_missed_records_aps_data_loads_in_dataset_jobs.sql](./examples/by-first-blocker/SEMANTIC_QUALIFIED_COLUMN_NOT_FOUND_IN_TABLE/01-APS_insert_missed_records_aps_data_loads_in_dataset_jobs.sql) |
| `SEMANTIC_UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES` | 15 | `(no parser grammar test — author/out of scope)` | [01-validate_sspm_forward_fill_lifetime_credits_at_inst.sql](./examples/by-first-blocker/SEMANTIC_UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES/01-validate_sspm_forward_fill_lifetime_credits_at_inst.sql) |
| `SET_SESSION` | 1 | `(no parser grammar test — author/out of scope)` | [01-validate_the_all_withdrawn.sql](./examples/by-first-blocker/SET_SESSION/01-validate_the_all_withdrawn.sql) |
| `SNOWFLAKE_CREATE_OR_REPLACE` | 60 | `SqlEventWalkerMaestroFleetPostgresDdlV0Test` | [01-load_monitoring.sql](./examples/by-first-blocker/SNOWFLAKE_CREATE_OR_REPLACE/01-load_monitoring.sql) |
| `SNOWFLAKE_VARIANT_PATH` | 1 | `SqlEventWalkerMaestroFleetSnowflakeDmlV0Test` | [01-pretransform_insert_into_pa_status_service_transformed.sql](./examples/by-first-blocker/SNOWFLAKE_VARIANT_PATH/01-pretransform_insert_into_pa_status_service_transformed.sql) |
| `STRING_LITERAL_BACKSLASH` | 4 | `SqlEventWalkerMaestroFleetStringLiteralV0Test` | [01-insert_into_aps_eabcourselkp.sql](./examples/by-first-blocker/STRING_LITERAL_BACKSLASH/01-insert_into_aps_eabcourselkp.sql) |
| `SUBSTRING_FROM` | 2 | `SqlEventWalkerMaestroFleetPostgresQueryV0Test` | [01-insert_into_aps_configdatamappinglkp.sql](./examples/by-first-blocker/SUBSTRING_FROM/01-insert_into_aps_configdatamappinglkp.sql) |
| `TRIM_WITHOUT_FROM` | 227 | `SqlEventWalkerMaestroFleetPostgresEtlV0Test` | [01-update_aps_eabacademicyearlkp_dm_eab_academic_year_academic_year_code.sql](./examples/by-first-blocker/TRIM_WITHOUT_FROM/01-update_aps_eabacademicyearlkp_dm_eab_academic_year_academic_year_code.sql) |
| `TRUNCATE_RESTART_IDENTITY` | 322 | `SqlEventWalkerMaestroFleetPostgresEtlV0Test` | [01-insert_gdcategory.sql](./examples/by-first-blocker/TRUNCATE_RESTART_IDENTITY/01-insert_gdcategory.sql) |
| `UNEXPECTED_EOF` | 1 | `(no parser grammar test — author/out of scope)` | [01-testing_new_major_logic.sql](./examples/by-first-blocker/UNEXPECTED_EOF/01-testing_new_major_logic.sql) |
| `VARIABLE_AS_QUALIFIER` | 7 | `SqlEventWalkerMaestroFleetSubstitutionQualifierV0Test` | [01-reset_sequences.sql](./examples/by-first-blocker/VARIABLE_AS_QUALIFIER/01-reset_sequences.sql) |
| `WITHIN_GROUP_LISTAGG` | 3 | `SqlEventWalkerMaestroFleetSnowflakeDmlV0Test` | [01-APS_update_success_bundle_status_for_missed_panto_loads_in_dataset_jobs.sql](./examples/by-first-blocker/WITHIN_GROUP_LISTAGG/01-APS_update_success_bundle_status_for_missed_panto_loads_in_dataset_jobs.sql) |
| `WITH_RECURSIVE` | 3 | `SqlEventWalkerMaestroFleetPostgresQueryV0Test` | [01-insert_into_ds_aps_eabfinanceaccount.sql](./examples/by-first-blocker/WITH_RECURSIVE/01-insert_into_ds_aps_eabfinanceaccount.sql) |

## Additional fixtures

| Topic | File | Test class |
|-------|------|------------|
| `INSERT_TARGET_THEN_WITH` (second sample) | [examples/INSERT_TARGET_THEN_WITH/01-insert_gdyieldiq.sql](./examples/INSERT_TARGET_THEN_WITH/01-insert_gdyieldiq.sql) | `SqlEventWalkerMaestroFleetPostgresInsertSourceV0Test` |

## Probe-only labels (classifier ready; verify on next full fleet run)

These appear in Minos `build_report.py` / `rootcause.js` but had **zero** first-blocker rows in the Dec 2026 full fleet; still add unit tests when SQL is found or from probe extracts:

- `CREATE_TABLE_IF_NOT_EXISTS`
- `REGEX_MATCH_OPERATOR`
- `SUBSTRING_REGEX_2ARG` (fleet uses `SUBSTRING(x, 'pattern')` in chains — see `insert_into_aps_eabcourselkp.sql` neutralization chain)
- `PARENTHESIZED_WITH_QUERY`

## data_tests probe (updated assessment tool)

Minos `pss-compatibility-assessment/report/` probe on `data_tests/` (19 statements) highlights:

| Chain | Fixture |
|-------|---------|
| `CAST_IN_VALUES` | [CAST_IN_VALUES/01-testing_alerts_cases.sql](./examples/by-first-blocker/CAST_IN_VALUES/01-testing_alerts_cases.sql) |
| `DISTINCT_ON` → `ORDER_BY_IS_NULL` | [DISTINCT_ON/01-testing_backfill_logic.sql](./examples/by-first-blocker/DISTINCT_ON/01-testing_backfill_logic.sql) |
| `SELECT_WHERE_WITHOUT_FROM` → `OTHER_SYNTAX` | [SELECT_WHERE_WITHOUT_FROM/01-testing_backfill_logic.sql](./examples/by-first-blocker/SELECT_WHERE_WITHOUT_FROM/01-testing_backfill_logic.sql) |

Tooling: [TOOLING.md](./TOOLING.md).

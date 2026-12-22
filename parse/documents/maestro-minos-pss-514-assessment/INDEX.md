# Example index

Total index entries: 204

| Section | Category / chain | Source | Artifact |
|---|---|---|---|
| by-first-blocker | TRUNCATE_RESTART_IDENTITY | `minos/products/alrfaa/transformations/insert_gdcategory.sql` | 01-insert_gdcategory.sql |
| by-first-blocker | TRUNCATE_RESTART_IDENTITY | `minos/products/alrfaa/transformations/insert_gdcohort.sql` | 02-insert_gdcohort.sql |
| by-first-blocker | TRUNCATE_RESTART_IDENTITY | `minos/products/alrfaa/transformations/insert_gdcontactyear.sql` | 03-insert_gdcontactyear.sql |
| by-first-blocker | TRIM_WITHOUT_FROM | `minos/products/aps/transformations/update_aps_eabacademicyearlkp_dm_eab_academic_year_academic_year_code.sql` | 01-update_aps_eabacademicyearlkp_dm_eab_academic_year_academic_year_code.sql |
| by-first-blocker | TRIM_WITHOUT_FROM | `minos/products/aps/transformations/update_aps_eabacademicyearlkp_dm_eab_academic_year_academic_year_desc.sql` | 02-update_aps_eabacademicyearlkp_dm_eab_academic_year_academic_year_desc.sql |
| by-first-blocker | TRIM_WITHOUT_FROM | `minos/products/aps/transformations/update_aps_eabacademicyearlkp_dm_eab_academic_year_term_desc.sql` | 03-update_aps_eabacademicyearlkp_dm_eab_academic_year_term_desc.sql |
| by-first-blocker | PG_MAINTENANCE_STATEMENT | `minos/products/aps/transformations/vacuum_freeze_analyze_aps_eabcourselkp.sql` | 01-vacuum_freeze_analyze_aps_eabcourselkp.sql |
| by-first-blocker | PG_MAINTENANCE_STATEMENT | `minos/products/aps/transformations/vacuum_freeze_analyze_aps_eabprogramlkp.sql` | 02-vacuum_freeze_analyze_aps_eabprogramlkp.sql |
| by-first-blocker | PG_MAINTENANCE_STATEMENT | `minos/products/aps/transformations/vacuum_freeze_analyze_aps_gdfacultycoursecredit.sql` | 03-vacuum_freeze_analyze_aps_gdfacultycoursecredit.sql |
| by-first-blocker | CREATE_INDEX_VARIANT | `minos/products/aps/transformations/insert_into_aps_gdfacultycoursecredit_from_sc.sql` | 01-insert_into_aps_gdfacultycoursecredit_from_sc.sql |
| by-first-blocker | CREATE_INDEX_VARIANT | `minos/products/aps/transformations/insert_into_aps_gdoperatingledger.sql` | 02-insert_into_aps_gdoperatingledger.sql |
| by-first-blocker | CREATE_INDEX_VARIANT | `minos/products/aps/transformations/insert_into_aps_gdstudentprogrambyterm.sql` | 03-insert_into_aps_gdstudentprogrambyterm.sql |
| by-first-blocker | MEDUSA_CUSTOM_SQL_SLOT | `minos/products/aps/transformations/custom_insert_into_aps_gdcampus.sql` | 01-custom_insert_into_aps_gdcampus.sql |
| by-first-blocker | MEDUSA_CUSTOM_SQL_SLOT | `minos/products/aps/transformations/custom_insert_into_aps_gdcollege.sql` | 02-custom_insert_into_aps_gdcollege.sql |
| by-first-blocker | MEDUSA_CUSTOM_SQL_SLOT | `minos/products/aps/transformations/custom_insert_into_aps_gdconcentration.sql` | 03-custom_insert_into_aps_gdconcentration.sql |
| by-first-blocker | SNOWFLAKE_CREATE_OR_REPLACE | `analytics_load_monitoring/load_monitoring/load_monitoring.sql` | 01-load_monitoring.sql |
| by-first-blocker | SNOWFLAKE_CREATE_OR_REPLACE | `analytics_load_monitoring/load_monitoring/load_monitoring.sql` | 02-load_monitoring.sql |
| by-first-blocker | SNOWFLAKE_CREATE_OR_REPLACE | `analytics_load_monitoring/load_monitoring/load_monitoring.sql` | 03-load_monitoring.sql |
| by-first-blocker | INSERT_TARGET_THEN_WITH | `minos/products/alrfao/transformations/insert_gdyieldiq.sql` | 01-insert_gdyieldiq.sql |
| by-first-blocker | INSERT_TARGET_THEN_WITH | `minos/products/aps/transformations/insert_into_aps_gdoperatingledger.sql` | 02-insert_into_aps_gdoperatingledger.sql |
| by-first-blocker | INSERT_TARGET_THEN_WITH | `minos/products/campus/transformations/05_1_1_insert_gdstudentbyterm.sql` | 03-05_1_1_insert_gdstudentbyterm.sql |
| by-first-blocker | CREATE_TEMP_TABLE | `minos/products/aps/transformations/insert_into_aps_gdfacultycoursecredit_current_and_previous_terms.sql` | 01-insert_into_aps_gdfacultycoursecredit_current_and_previous_terms.sql |
| by-first-blocker | CREATE_TEMP_TABLE | `minos/products/aps/transformations/insert_into_aps_gdfacultycoursecredit_future_terms.sql` | 02-insert_into_aps_gdfacultycoursecredit_future_terms.sql |
| by-first-blocker | CREATE_TEMP_TABLE | `minos/products/aps/transformations/insert_into_aps_gdoperatingledger.sql` | 03-insert_into_aps_gdoperatingledger.sql |
| by-first-blocker | SEMANTIC:UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES | `minos/data_tests/validate_sspm_forward_fill_lifetime_credits_at_inst.sql` | 01-validate_sspm_forward_fill_lifetime_credits_at_inst.sql |
| by-first-blocker | SEMANTIC:UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES | `minos/products/aps/transformations/insert_into_aps_eabprogramlkp.sql` | 02-insert_into_aps_eabprogramlkp.sql |
| by-first-blocker | SEMANTIC:UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES | `minos/products/aps/transformations/update_aps_gdfacultycoursecredit_calculated_master_course_ind.sql` | 03-update_aps_gdfacultycoursecredit_calculated_master_course_ind.sql |
| by-first-blocker | SEMANTIC:DUPLICATE_INTERFACE_COLUMNS | `analytics_load_monitoring/load_monitoring/APS_insert_broken_E2E_jobs_in_dataset_jobs.sql` | 01-APS_insert_broken_E2E_jobs_in_dataset_jobs.sql |
| by-first-blocker | SEMANTIC:DUPLICATE_INTERFACE_COLUMNS | `minos/products/aps/transformations/insert_into_aps_configcoursecrosswalklkp.sql` | 02-insert_into_aps_configcoursecrosswalklkp.sql |
| by-first-blocker | SEMANTIC:DUPLICATE_INTERFACE_COLUMNS | `minos/products/aps/transformations/insert_into_aps_gdfacultycoursecredit_from_sc.sql` | 03-insert_into_aps_gdfacultycoursecredit_from_sc.sql |
| by-first-blocker | SEMANTIC:INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH | `minos/products/campus/transformations/01_02_insert_gdterm.sql` | 01-01_02_insert_gdterm.sql |
| by-first-blocker | SEMANTIC:INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH | `minos/products/campus/transformations/02_insert_gdstudent.sql` | 02-02_insert_gdstudent.sql |
| by-first-blocker | SEMANTIC:INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH | `minos/products/campus/transformations/02_insert_gdstudent.sql` | 03-02_insert_gdstudent.sql |
| by-first-blocker | DISTINCT_ON | `minos/data_tests/testing_backfill_logic.sql` | 01-testing_backfill_logic.sql |
| by-first-blocker | DISTINCT_ON | `minos/data_tests/testing_new_major_logic.sql` | 02-testing_new_major_logic.sql |
| by-first-blocker | DISTINCT_ON | `minos/products/aps/transformations/insert_into_aps_gdstudentcourse.sql` | 03-insert_into_aps_gdstudentcourse.sql |
| by-first-blocker | SELECT_WHERE_WITHOUT_FROM | `minos/data_tests/testing_backfill_logic.sql` | 01-testing_backfill_logic.sql |
| by-first-blocker | SELECT_WHERE_WITHOUT_FROM | `minos/products/aps/transformations/insert_into_aps_gdenrollmentfactor.sql` | 02-insert_into_aps_gdenrollmentfactor.sql |
| by-first-blocker | SELECT_WHERE_WITHOUT_FROM | `minos/products/aps/transformations/insert_into_quality_gates_metric_datadecrease_and_mismatch.sql` | 03-insert_into_quality_gates_metric_datadecrease_and_mismatch.sql |
| by-first-blocker | AT_TIME_ZONE | `minos/products/campus/transformations/13_insert_gdappointments.sql` | 01-13_insert_gdappointments.sql |
| by-first-blocker | AT_TIME_ZONE | `minos/products/campus/transformations/14_insert_gdappointments.sql` | 02-14_insert_gdappointments.sql |
| by-first-blocker | AT_TIME_ZONE | `minos/products/campus/transformations/21_1_insert_gdmessages.sql` | 03-21_1_insert_gdmessages.sql |
| by-first-blocker | VARIABLE_AS_QUALIFIER | `pas_ad_hoc_scripts/SQL/reset_sequences.sql` | 01-reset_sequences.sql |
| by-first-blocker | VARIABLE_AS_QUALIFIER | `pas_ad_hoc_scripts/reset_sequences.sql` | 02-reset_sequences.sql |
| by-first-blocker | VARIABLE_AS_QUALIFIER | `platform_analytics/ds_aps/sql/benchmarking_push_sql_templates/app_benchmarking_courses.sql` | 03-app_benchmarking_courses.sql |
| by-first-blocker | SEMANTIC:QUALIFIED_COLUMN_NOT_FOUND_IN_TABLE | `analytics_load_monitoring/load_monitoring/APS_insert_missed_records_aps_data_loads_in_dataset_jobs.sql` | 01-APS_insert_missed_records_aps_data_loads_in_dataset_jobs.sql |
| by-first-blocker | SEMANTIC:QUALIFIED_COLUMN_NOT_FOUND_IN_TABLE | `minos/products/aps/transformations/insert_into_aps_gd_benchmarkcohort.sql` | 02-insert_into_aps_gd_benchmarkcohort.sql |
| by-first-blocker | SEMANTIC:QUALIFIED_COLUMN_NOT_FOUND_IN_TABLE | `minos/products/aps/transformations/insert_into_aps_gdbenchmarkinstitutions.sql` | 03-insert_into_aps_gdbenchmarkinstitutions.sql |
| by-first-blocker | JSON_OPERATOR | `minos/products/campus/transformations/29_02_update_gdstudents_firstterm.sql` | 01-29_02_update_gdstudents_firstterm.sql |
| by-first-blocker | JSON_OPERATOR | `minos/products/campus/transformations/32_insert_gdsgstudentactivity_login.sql` | 02-32_insert_gdsgstudentactivity_login.sql |
| by-first-blocker | JSON_OPERATOR | `minos/products/campus/transformations/33_2_insert_gdsgstudentactivity_tandcaccepted.sql` | 03-33_2_insert_gdsgstudentactivity_tandcaccepted.sql |
| by-first-blocker | ARRAY_CONSTRUCTOR | `minos/products/campus/transformations/ir_insert_gdstudentmajorbyterm_MultipleMajor.sql` | 01-ir_insert_gdstudentmajorbyterm_MultipleMajor.sql |
| by-first-blocker | ARRAY_CONSTRUCTOR | `minos/products/campus/transformations/ir_insert_gdstudentmajorbyterm_SingleMajor.sql` | 02-ir_insert_gdstudentmajorbyterm_SingleMajor.sql |
| by-first-blocker | ARRAY_CONSTRUCTOR | `redash/utils/sync_managed_groups.sql` | 03-sync_managed_groups.sql |
| by-first-blocker | E_ESCAPE_STRING | `pas_ad_hoc_scripts/release_scripts/aps_r3/APS_R3_TempMappingUpdate.sql` | 01-APS_R3_TempMappingUpdate.sql |
| by-first-blocker | E_ESCAPE_STRING | `pas_ad_hoc_scripts/release_scripts/aps_r3/APS_R3_TempMappingUpdate.sql` | 02-APS_R3_TempMappingUpdate.sql |
| by-first-blocker | E_ESCAPE_STRING | `pas_ad_hoc_scripts/release_scripts/aps_r3/APS_R3_TempMappingUpdate.sql` | 03-APS_R3_TempMappingUpdate.sql |
| by-first-blocker | MERGE_STATEMENT | `analytics_load_monitoring/load_monitoring/pretransform_insert_into_dataset_member.sql` | 01-pretransform_insert_into_dataset_member.sql |
| by-first-blocker | MERGE_STATEMENT | `analytics_load_monitoring/load_monitoring/pretransform_insert_into_dataset_product.sql` | 02-pretransform_insert_into_dataset_product.sql |
| by-first-blocker | MERGE_STATEMENT | `analytics_load_monitoring/load_monitoring/pretransform_insert_into_jobtype_description.sql` | 03-pretransform_insert_into_jobtype_description.sql |
| by-first-blocker | SEMANTIC:QUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIAS | `minos/data_tests/testing_alerts_cases.sql` | 01-testing_alerts_cases.sql |
| by-first-blocker | SEMANTIC:QUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIAS | `minos/data_tests/testing_alerts_cases.sql` | 02-testing_alerts_cases.sql |
| by-first-blocker | SEMANTIC:QUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIAS | `minos/data_tests/testing_alerts_cases.sql` | 03-testing_alerts_cases.sql |
| by-first-blocker | POSTFIX_NOTNULL | `minos/products/aps/transformations/insert_into_aps_eabacademicyearlkp.sql` | 01-insert_into_aps_eabacademicyearlkp.sql |
| by-first-blocker | POSTFIX_NOTNULL | `minos/products/aps/transformations/update_aps_gdcourse_section_day_time.sql` | 02-update_aps_gdcourse_section_day_time.sql |
| by-first-blocker | POSTFIX_NOTNULL | `minos/products/aps/transformations/update_aps_gdfacultycoursecredit_instructor_fields.sql` | 03-update_aps_gdfacultycoursecredit_instructor_fields.sql |
| by-first-blocker | STRING_LITERAL_BACKSLASH | `minos/products/aps/transformations/insert_into_aps_eabcourselkp.sql` | 01-insert_into_aps_eabcourselkp.sql |
| by-first-blocker | STRING_LITERAL_BACKSLASH | `minos/products/campus/transformations/dev_stage_pre_scoring_insert_eabscorefilterstudentinfo.sql` | 02-dev_stage_pre_scoring_insert_eabscorefilterstudentinfo.sql |
| by-first-blocker | STRING_LITERAL_BACKSLASH | `minos/products/campus/transformations/pre_scoring_insert_eabscorefilterstudentinfo.sql` | 03-pre_scoring_insert_eabscorefilterstudentinfo.sql |
| by-first-blocker | AGGREGATE_DISTINCT | `minos/products/aps/transformations/insert_into_aps_gdcourse.sql` | 01-insert_into_aps_gdcourse.sql |
| by-first-blocker | AGGREGATE_DISTINCT | `minos/products/campus/transformations/ir_insert_gdstudentbycourse.sql` | 02-ir_insert_gdstudentbycourse.sql |
| by-first-blocker | AGGREGATE_DISTINCT | `minos/products/campus/transformations/ir_update_gdstudentbycourse_coursename_coursecd_ADB.sql` | 03-ir_update_gdstudentbycourse_coursename_coursecd_ADB.sql |
| by-first-blocker | KEYWORD_AS_IDENTIFIER | `minos/products/campus/transformations/46_insert_gdsgcoursesection.sql` | 01-46_insert_gdsgcoursesection.sql |
| by-first-blocker | KEYWORD_AS_IDENTIFIER | `minos/products/campus/transformations/47_insert_gdsgstudentavailability.sql` | 02-47_insert_gdsgstudentavailability.sql |
| by-first-blocker | KEYWORD_AS_IDENTIFIER | `minos/products/campus/transformations/67_insert_gdhour.sql` | 03-67_insert_gdhour.sql |
| by-first-blocker | PG_DO_BLOCK | `minos/products/campus/transformations/union_fd_adb_delete_eabstudentgraduationevent.sql` | 01-union_fd_adb_delete_eabstudentgraduationevent.sql |
| by-first-blocker | PG_DO_BLOCK | `minos/products/campus/transformations/union_fd_adb_delete_unionstudentattributecustom.sql` | 02-union_fd_adb_delete_unionstudentattributecustom.sql |
| by-first-blocker | PG_DO_BLOCK | `minos/products/campus/transformations/union_fd_adb_delete_unionstudentattributelkp.sql` | 03-union_fd_adb_delete_unionstudentattributelkp.sql |
| by-first-blocker | WITHIN_GROUP_LISTAGG | `analytics_load_monitoring/load_monitoring/APS_update_success_bundle_status_for_missed_panto_loads_in_dataset_jobs.sql` | 01-APS_update_success_bundle_status_for_missed_panto_loads_in_dataset_jobs.sql |
| by-first-blocker | WITHIN_GROUP_LISTAGG | `analytics_load_monitoring/load_monitoring/APS_update_success_bundle_status_in_dataset_jobs.sql` | 02-APS_update_success_bundle_status_in_dataset_jobs.sql |
| by-first-blocker | WITHIN_GROUP_LISTAGG | `analytics_load_monitoring/load_monitoring/CAMPUS_update_bundle_status_in_dataset_jobs.sql` | 03-CAMPUS_update_bundle_status_in_dataset_jobs.sql |
| by-first-blocker | AGGREGATE_FILTER | `minos/data_tests/validate_the_all_withdrawn.sql` | 01-validate_the_all_withdrawn.sql |
| by-first-blocker | AGGREGATE_FILTER | `minos/products/campus/transformations/dev_stage_pre_scoring_insert_eabscorefilterstudent.sql` | 02-dev_stage_pre_scoring_insert_eabscorefilterstudent.sql |
| by-first-blocker | AGGREGATE_FILTER | `minos/products/campus/transformations/pre_scoring_insert_eabscorefilterstudent.sql` | 03-pre_scoring_insert_eabscorefilterstudent.sql |
| by-first-blocker | WITH_RECURSIVE | `minos/products/aps/transformations/insert_into_ds_aps_eabfinanceaccount.sql` | 01-insert_into_ds_aps_eabfinanceaccount.sql |
| by-first-blocker | WITH_RECURSIVE | `minos/products/aps/transformations/update_aps_eabfinancelkp_dm_eab_cost_college_name_predecessor_value.sql` | 02-update_aps_eabfinancelkp_dm_eab_cost_college_name_predecessor_value.sql |
| by-first-blocker | WITH_RECURSIVE | `minos/products/aps/transformations/update_aps_eabfinancelkp_dm_eab_cost_department_name_predecessor_value.sql` | 03-update_aps_eabfinancelkp_dm_eab_cost_department_name_predecessor_value.sql |
| by-first-blocker | CTE_INSIDE_SUBQUERY | `minos/products/aps/transformations/update_aps_eabprogramlkp_is_active.sql` | 01-update_aps_eabprogramlkp_is_active.sql |
| by-first-blocker | CTE_INSIDE_SUBQUERY | `minos/products/aps/transformations/update_aps_eabstudentlkp_is_active.sql` | 02-update_aps_eabstudentlkp_is_active.sql |
| by-first-blocker | CTE_INSIDE_SUBQUERY | `pas_ad_hoc_scripts/calculate_transformation_times.sql` | 03-calculate_transformation_times.sql |
| by-first-blocker | AGGREGATE_ORDER_BY | `minos/products/aps/transformations/update_ds_aps_eabdepartment_department_code.sql` | 01-update_ds_aps_eabdepartment_department_code.sql |
| by-first-blocker | AGGREGATE_ORDER_BY | `minos/products/campus/transformations/dev_stage_pre_scoring_update_eabscorefilterstudentinfo.sql` | 02-dev_stage_pre_scoring_update_eabscorefilterstudentinfo.sql |
| by-first-blocker | AGGREGATE_ORDER_BY | `minos/products/campus/transformations/pre_scoring_update_eabscorefilterstudentinfo.sql` | 03-pre_scoring_update_eabscorefilterstudentinfo.sql |
| by-first-blocker | PSQL_META_COMMAND | `redash/utils/sync_default_group_permissions.sql` | 01-sync_default_group_permissions.sql |
| by-first-blocker | PSQL_META_COMMAND | `redash/utils/sync_managed_groups.sql` | 02-sync_managed_groups.sql |
| by-first-blocker | PSQL_META_COMMAND | `redash/utils/sync_org_auth_settings.sql` | 03-sync_org_auth_settings.sql |
| by-first-blocker | PSQL_VARIABLE | `redash/utils/sync_default_group_permissions.sql` | 01-sync_default_group_permissions.sql |
| by-first-blocker | PSQL_VARIABLE | `redash/utils/sync_default_group_permissions.sql` | 02-sync_default_group_permissions.sql |
| by-first-blocker | PSQL_VARIABLE | `redash/utils/sync_managed_groups.sql` | 03-sync_managed_groups.sql |
| by-first-blocker | SUBSTRING_FROM | `minos/products/aps/transformations/insert_into_aps_configdatamappinglkp.sql` | 01-insert_into_aps_configdatamappinglkp.sql |
| by-first-blocker | SUBSTRING_FROM | `minos/products/aps/transformations/update_aps_eabcourselkp_eab_course_level.sql` | 02-update_aps_eabcourselkp_eab_course_level.sql |
| by-first-blocker | INVALID_SQL_HASH_COMMENT | `pas_ad_hoc_scripts/release_scripts/aps_r3/APS_R3_TempMappingUpdate.sql` | 01-APS_R3_TempMappingUpdate.sql |
| by-first-blocker | INVALID_SQL_HASH_COMMENT | `pas_ad_hoc_scripts/release_scripts/aps_r3/APS_R3_TempMappingUpdate_PROD.sql` | 02-APS_R3_TempMappingUpdate_PROD.sql |
| by-first-blocker | EMPTY_IN_LIST | `pas_ad_hoc_scripts/release_scripts/aps_r3/APS_R3_TempMappingUpdate.sql` | 01-APS_R3_TempMappingUpdate.sql |
| by-first-blocker | EMPTY_IN_LIST | `pas_ad_hoc_scripts/release_scripts/aps_r3/APS_R3_TempMappingUpdate_PROD.sql` | 02-APS_R3_TempMappingUpdate_PROD.sql |
| by-first-blocker | SNOWFLAKE_VARIANT_PATH | `analytics_load_monitoring/load_monitoring/pretransform_insert_into_pa_status_service_transformed.sql` | 01-pretransform_insert_into_pa_status_service_transformed.sql |
| by-first-blocker | CAST_IN_VALUES | `minos/data_tests/testing_alerts_cases.sql` | 01-testing_alerts_cases.sql |
| by-first-blocker | UNEXPECTED_EOF | `minos/data_tests/testing_new_major_logic.sql` | 01-testing_new_major_logic.sql |
| by-first-blocker | SET_SESSION | `minos/data_tests/validate_the_all_withdrawn.sql` | 01-validate_the_all_withdrawn.sql |
| by-first-blocker | LIKE_ALL_ANY_ARRAY | `minos/products/aps/transformations/insert_into_quality_gates_ruleresult_data_decrease_and_mismtach.sql` | 01-insert_into_quality_gates_ruleresult_data_decrease_and_mismtach.sql |
| by-first-blocker | CONCAT_MIXED_WITH_ARITHMETIC | `minos/products/aps/transformations/update_aps_gdterm_predictive_ind.sql` | 01-update_aps_gdterm_predictive_ind.sql |
| by-first-blocker | NEGATIVE_LITERAL_IN_VALUES | `minos/products/campus/transformations/11_1_insert_gdstaff.sql` | 01-11_1_insert_gdstaff.sql |
| by-first-blocker | OTHER_SYNTAX | `minos/products/campus/transformations/ir_insert_gdstudentmajorbyterm_null_majors_with_grad_majors.sql` | 01-ir_insert_gdstudentmajorbyterm_null_majors_with_grad_majors.sql |
| by-first-blocker | PARENTHESIZED_JOIN | `minos/products/campus/transformations/rm_insert_riskmodelstd.sql` | 01-rm_insert_riskmodelstd.sql |
| semantic-parse-ok | DUPLICATE_INTERFACE_COLUMNS | `analytics_load_monitoring/load_monitoring/APS_insert_broken_E2E_jobs_in_dataset_jobs.sql` | 01-DUPLICATE_INTERFACE_COLUMNS-APS_insert_broken_E2E_jobs_in_dataset_jobs.sql |
| semantic-parse-ok | QUALIFIED_COLUMN_NOT_FOUND_IN_TABLE | `analytics_load_monitoring/load_monitoring/APS_insert_missed_records_aps_data_loads_in_dataset_jobs.sql` | 02-QUALIFIED_COLUMN_NOT_FOUND_IN_TABLE-APS_insert_missed_records_aps_data_loads_in_dataset_jobs.sql |
| semantic-parse-ok | QUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIAS | `minos/data_tests/testing_alerts_cases.sql` | 03-QUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIAS-testing_alerts_cases.sql |
| semantic-parse-ok | QUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIAS | `minos/data_tests/testing_alerts_cases.sql` | 04-QUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIAS-testing_alerts_cases.sql |
| semantic-parse-ok | QUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIAS | `minos/data_tests/testing_alerts_cases.sql` | 05-QUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIAS-testing_alerts_cases.sql |
| semantic-parse-ok | UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES | `minos/data_tests/validate_sspm_forward_fill_lifetime_credits_at_inst.sql` | 06-UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES-validate_sspm_forward_fill_lifetime_credits_at_inst.sql |
| semantic-parse-ok | DUPLICATE_INTERFACE_COLUMNS | `minos/products/aps/transformations/insert_into_aps_configcoursecrosswalklkp.sql` | 07-DUPLICATE_INTERFACE_COLUMNS-insert_into_aps_configcoursecrosswalklkp.sql |
| semantic-parse-ok | UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES | `minos/products/aps/transformations/insert_into_aps_eabprogramlkp.sql` | 08-UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES-insert_into_aps_eabprogramlkp.sql |
| semantic-parse-ok | QUALIFIED_COLUMN_NOT_FOUND_IN_TABLE | `minos/products/aps/transformations/insert_into_aps_gd_benchmarkcohort.sql` | 09-QUALIFIED_COLUMN_NOT_FOUND_IN_TABLE-insert_into_aps_gd_benchmarkcohort.sql |
| semantic-parse-ok | QUALIFIED_COLUMN_NOT_FOUND_IN_TABLE | `minos/products/aps/transformations/insert_into_aps_gdbenchmarkinstitutions.sql` | 10-QUALIFIED_COLUMN_NOT_FOUND_IN_TABLE-insert_into_aps_gdbenchmarkinstitutions.sql |
| semantic-parse-ok | DUPLICATE_INTERFACE_COLUMNS | `minos/products/aps/transformations/insert_into_aps_gdfacultycoursecredit_from_sc.sql` | 11-DUPLICATE_INTERFACE_COLUMNS-insert_into_aps_gdfacultycoursecredit_from_sc.sql |
| semantic-parse-ok | QUALIFIED_COLUMN_NOT_FOUND_IN_TABLE | `minos/products/aps/transformations/insert_into_aps_gdmembercohortselection.sql` | 12-QUALIFIED_COLUMN_NOT_FOUND_IN_TABLE-insert_into_aps_gdmembercohortselection.sql |
| semantic-parse-ok | QUALIFIED_COLUMN_NOT_FOUND_IN_TABLE | `minos/products/aps/transformations/insert_into_ds_aps_eabterm.sql` | 13-QUALIFIED_COLUMN_NOT_FOUND_IN_TABLE-insert_into_ds_aps_eabterm.sql |
| semantic-parse-ok | UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES | `minos/products/aps/transformations/update_aps_gdfacultycoursecredit_calculated_master_course_ind.sql` | 14-UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES-update_aps_gdfacultycoursecredit_calculated_master_course_ind.sql |
| semantic-parse-ok | UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES | `minos/products/aps/transformations/update_aps_gdfacultycoursecredit_member_master_course_ind.sql` | 15-UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES-update_aps_gdfacultycoursecredit_member_master_course_ind.sql |
| semantic-parse-ok | UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES | `minos/products/aps/transformations/update_aps_gdstudentprogrambyterm_2_year_grad_ind.sql` | 16-UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES-update_aps_gdstudentprogrambyterm_2_year_grad_ind.sql |
| semantic-parse-ok | UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES | `minos/products/aps/transformations/update_aps_gdstudentprogrambyterm_4_year_grad_ind.sql` | 17-UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES-update_aps_gdstudentprogrambyterm_4_year_grad_ind.sql |
| semantic-parse-ok | DUPLICATE_INTERFACE_COLUMNS | `minos/products/campus/transformations/01_01_insert_gdterm.sql` | 18-DUPLICATE_INTERFACE_COLUMNS-01_01_insert_gdterm.sql |
| semantic-parse-ok | INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH | `minos/products/campus/transformations/01_02_insert_gdterm.sql` | 19-INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH-01_02_insert_gdterm.sql |
| semantic-parse-ok | DUPLICATE_INTERFACE_COLUMNS | `minos/products/campus/transformations/01_03_insert_gdterm.sql` | 20-DUPLICATE_INTERFACE_COLUMNS-01_03_insert_gdterm.sql |
| semantic-parse-ok | INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH | `minos/products/campus/transformations/02_insert_gdstudent.sql` | 21-INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH-02_insert_gdstudent.sql |
| semantic-parse-ok | INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH | `minos/products/campus/transformations/02_insert_gdstudent.sql` | 22-INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH-02_insert_gdstudent.sql |
| semantic-parse-ok | INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH | `minos/products/campus/transformations/02_insert_gdstudent.sql` | 23-INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH-02_insert_gdstudent.sql |
| semantic-parse-ok | QUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIAS | `minos/products/campus/transformations/05_3_updategdstudentsbyterm_termrank.sql` | 24-QUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIAS-05_3_updategdstudentsbyterm_termrank.sql |
| semantic-parse-ok | INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH | `minos/products/campus/transformations/26_insert_gdstudentbyterm_graduationkey.sql` | 25-INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH-26_insert_gdstudentbyterm_graduationkey.sql |
| semantic-parse-ok | DUPLICATE_INTERFACE_COLUMNS | `minos/products/campus/transformations/29_01_insert_gdsgfirstterm.sql` | 26-DUPLICATE_INTERFACE_COLUMNS-29_01_insert_gdsgfirstterm.sql |
| semantic-parse-ok | DUPLICATE_INTERFACE_COLUMNS | `minos/products/campus/transformations/48_insert_gdsgstudentplanalert_courseoutoforder.sql` | 27-DUPLICATE_INTERFACE_COLUMNS-48_insert_gdsgstudentplanalert_courseoutoforder.sql |
| semantic-parse-ok | UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES | `minos/products/campus/transformations/58_insert_gdappointmentstatusfilter.sql` | 28-UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES-58_insert_gdappointmentstatusfilter.sql |
| semantic-parse-ok | UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES | `minos/products/campus/transformations/59_insert_gdbooleanfilter.sql` | 29-UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES-59_insert_gdbooleanfilter.sql |
| semantic-parse-ok | UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES | `minos/products/campus/transformations/66_insert_gdgraduationlookup.sql` | 30-UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES-66_insert_gdgraduationlookup.sql |
| semantic-parse-ok | DUPLICATE_INTERFACE_COLUMNS | `minos/products/campus/transformations/85_2_insert_gdstudentbyterm_survey.sql` | 31-DUPLICATE_INTERFACE_COLUMNS-85_2_insert_gdstudentbyterm_survey.sql |
| semantic-parse-ok | UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES | `minos/products/campus/transformations/91_update_quality_gates_finalresult.sql` | 32-UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES-91_update_quality_gates_finalresult.sql |
| semantic-parse-ok | INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH | `minos/products/campus/transformations/dev_stage_pre_scoring_insert_eabscorestudenthash.sql` | 33-INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH-dev_stage_pre_scoring_insert_eabscorestudenthash.sql |
| semantic-parse-ok | DUPLICATE_INTERFACE_COLUMNS | `minos/products/campus/transformations/ir_insert_adb_eabregistrationmaplkp.sql` | 34-DUPLICATE_INTERFACE_COLUMNS-ir_insert_adb_eabregistrationmaplkp.sql |
| semantic-parse-ok | UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES | `minos/products/campus/transformations/ir_insert_eabgrademaplkp.sql` | 35-UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES-ir_insert_eabgrademaplkp.sql |
| semantic-parse-ok | UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES | `minos/products/campus/transformations/ir_insert_gdstudentbycourse.sql` | 36-UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES-ir_insert_gdstudentbycourse.sql |
| semantic-parse-ok | DUPLICATE_INTERFACE_COLUMNS | `minos/products/campus/transformations/ir_insert_gdstudentmajorbyterm_EverEnrolled.sql` | 37-DUPLICATE_INTERFACE_COLUMNS-ir_insert_gdstudentmajorbyterm_EverEnrolled.sql |
| semantic-parse-ok | UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES | `minos/products/campus/transformations/ir_update_eabgrademaplkp.sql` | 38-UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES-ir_update_eabgrademaplkp.sql |
| semantic-parse-ok | INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH | `minos/products/campus/transformations/pre_scoring_insert_eabscorestudenthash.sql` | 39-INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH-pre_scoring_insert_eabscorestudenthash.sql |
| semantic-parse-ok | INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH | `minos/products/campus/transformations/rm_insert_riskmodelstdprogresstermtmp.sql` | 40-INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH-rm_insert_riskmodelstdprogresstermtmp.sql |
| semantic-parse-ok | QUALIFIED_COLUMN_NOT_FOUND_IN_TABLE | `minos/products/campus/transformations/union_fd_adb_insert_eabstudentgraduationevent.sql` | 41-QUALIFIED_COLUMN_NOT_FOUND_IN_TABLE-union_fd_adb_insert_eabstudentgraduationevent.sql |
| semantic-parse-ok | UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES | `minos/products/campus/transformations/union_fd_adb_insert_into_unionstudentgraduationevent_adb_fd.sql` | 42-UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES-union_fd_adb_insert_into_unionstudentgraduationevent_adb_fd.sql |
| semantic-parse-ok | UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES | `minos/products/campus/transformations/union_fd_adb_update_quality_gates_finalresult.sql` | 43-UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES-union_fd_adb_update_quality_gates_finalresult.sql |
| semantic-parse-ok | INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH | `minos/products/enrollmentiq/transformations/insert_gdcustomfiltername.sql` | 44-INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH-insert_gdcustomfiltername.sql |
| semantic-parse-ok | INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH | `minos/products/esiq/transformations/insert_gdcustomfiltername.sql` | 45-INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH-insert_gdcustomfiltername.sql |
| neutralization-chains | WITH_RECURSIVE > CTE_COLUMN_LIST > AGGREGATE_ORDER_BY > STRING_LITERAL_BACKSLASH > SEMANTIC:INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH | `minos/products/aps/transformations/insert_into_ds_aps_eabfinanceaccount.sql` | 001-WITH_RECURSIVE_CTE_COLUMN_LIST_AGGREGATE_ORDER_BY_STRING_LITERAL_BACKSLASH_SEMAN |
| neutralization-chains | INSERT_TARGET_THEN_WITH > DISTINCT_ON > ARRAY_CONSTRUCTOR > AGGREGATE_FILTER > OTHER_SYNTAX | `minos/products/campus/transformations/ir_insert_gdstudentmajorbyterm_with_grad_majors.sql` | 002-INSERT_TARGET_THEN_WITH_DISTINCT_ON_ARRAY_CONSTRUCTOR_AGGREGATE_FILTER_OTHER_SYN |
| neutralization-chains | DISTINCT_ON > ARRAY_CONSTRUCTOR > AGGREGATE_FILTER > OTHER_SYNTAX | `minos/data_tests/testing_new_major_logic.sql` | 003-DISTINCT_ON_ARRAY_CONSTRUCTOR_AGGREGATE_FILTER_OTHER_SYNTAX |
| neutralization-chains | WITH_RECURSIVE > CTE_COLUMN_LIST > POSTFIX_NOTNULL > TRIM_WITHOUT_FROM | `minos/products/aps/transformations/update_aps_eabfinancelkp_dm_eab_cost_college_name_predecessor_value.sql` | 004-WITH_RECURSIVE_CTE_COLUMN_LIST_POSTFIX_NOTNULL_TRIM_WITHOUT_FROM |
| neutralization-chains | WITH_RECURSIVE > CTE_COLUMN_LIST > POSTFIX_NOTNULL > TRIM_WITHOUT_FROM | `minos/products/aps/transformations/update_aps_eabfinancelkp_dm_eab_cost_department_name_predecessor_value.sql` | 005-WITH_RECURSIVE_CTE_COLUMN_LIST_POSTFIX_NOTNULL_TRIM_WITHOUT_FROM |
| neutralization-chains | DISTINCT_ON > ORDER_BY_IS_NULL > SEMANTIC:UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES | `minos/data_tests/testing_backfill_logic.sql` | 006-DISTINCT_ON_ORDER_BY_IS_NULL_SEMANTIC_UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIA |
| neutralization-chains | SELECT_WHERE_WITHOUT_FROM > POSTFIX_NOTNULL > SEMANTIC:UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES | `minos/products/aps/transformations/insert_into_quality_gates_metric_dataexist.sql` | 007-SELECT_WHERE_WITHOUT_FROM_POSTFIX_NOTNULL_SEMANTIC_UNQUALIFIED_COLUMN_NOT_FOUND_ |
| neutralization-chains | LIKE_ALL_ANY_ARRAY > SUBSTRING_FROM > STRING_LITERAL_BACKSLASH | `minos/products/aps/transformations/insert_into_quality_gates_ruleresult_data_decrease_and_mismtach.sql` | 008-LIKE_ALL_ANY_ARRAY_SUBSTRING_FROM_STRING_LITERAL_BACKSLASH |
| neutralization-chains | INSERT_TARGET_THEN_WITH > STRING_LITERAL_BACKSLASH > SEMANTIC:INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH | `minos/products/campus/transformations/05_1_1_insert_gdstudentbyterm.sql` | 009-INSERT_TARGET_THEN_WITH_STRING_LITERAL_BACKSLASH_SEMANTIC_INSERT_TARGET_SOURCE_C |
| neutralization-chains | INSERT_TARGET_THEN_WITH > STRING_LITERAL_BACKSLASH > SEMANTIC:INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH | `minos/products/campus/transformations/05_1_2_insert_gdstudentbyterm.sql` | 010-INSERT_TARGET_THEN_WITH_STRING_LITERAL_BACKSLASH_SEMANTIC_INSERT_TARGET_SOURCE_C |
| neutralization-chains | INSERT_TARGET_THEN_WITH > JSON_OPERATOR > BOOLEAN_IS_TRUE | `minos/products/campus/transformations/41_insert_gdsgstudentactivity_oneclickregistration.sql` | 011-INSERT_TARGET_THEN_WITH_JSON_OPERATOR_BOOLEAN_IS_TRUE |
| neutralization-chains | JSON_OPERATOR > E_ESCAPE_STRING > SEMANTIC:INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH | `minos/products/campus/transformations/44_insert_gdsgstudentpoll.sql` | 012-JSON_OPERATOR_E_ESCAPE_STRING_SEMANTIC_INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATC |
| neutralization-chains | AGGREGATE_FILTER > NAMED_ARGUMENT > SEMANTIC:UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES | `minos/products/campus/transformations/dev_stage_pre_scoring_insert_eabscorefilterstudent.sql` | 013-AGGREGATE_FILTER_NAMED_ARGUMENT_SEMANTIC_UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_A |
| neutralization-chains | STRING_LITERAL_BACKSLASH > AGGREGATE_ORDER_BY > SEMANTIC:UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES | `minos/products/campus/transformations/dev_stage_pre_scoring_insert_eabscorefilterstudentinfo.sql` | 014-STRING_LITERAL_BACKSLASH_AGGREGATE_ORDER_BY_SEMANTIC_UNQUALIFIED_COLUMN_NOT_FOUN |
| neutralization-chains | INSERT_TARGET_THEN_WITH > AGGREGATE_ORDER_BY > ARRAY_SUBQUERY | `minos/products/campus/transformations/ir_insert_gdstudentmajorchangebyterm.sql` | 015-INSERT_TARGET_THEN_WITH_AGGREGATE_ORDER_BY_ARRAY_SUBQUERY |
| neutralization-chains | INSERT_TARGET_THEN_WITH > SELECT_WHERE_WITHOUT_FROM > OTHER_SYNTAX | `minos/products/campus/transformations/ir_insert_quality_gates_metric.sql` | 016-INSERT_TARGET_THEN_WITH_SELECT_WHERE_WITHOUT_FROM_OTHER_SYNTAX |
| neutralization-chains | AGGREGATE_FILTER > NAMED_ARGUMENT > SEMANTIC:UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES | `minos/products/campus/transformations/pre_scoring_insert_eabscorefilterstudent.sql` | 017-AGGREGATE_FILTER_NAMED_ARGUMENT_SEMANTIC_UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_A |
| neutralization-chains | STRING_LITERAL_BACKSLASH > AGGREGATE_ORDER_BY > SEMANTIC:UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES | `minos/products/campus/transformations/pre_scoring_insert_eabscorefilterstudentinfo.sql` | 018-STRING_LITERAL_BACKSLASH_AGGREGATE_ORDER_BY_SEMANTIC_UNQUALIFIED_COLUMN_NOT_FOUN |
| neutralization-chains | INSERT_TARGET_THEN_WITH > SELECT_WHERE_WITHOUT_FROM > SEMANTIC:UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES | `minos/products/campus/transformations/union_fd_adb_categorical_insert_quality_gates_metric.sql` | 019-INSERT_TARGET_THEN_WITH_SELECT_WHERE_WITHOUT_FROM_SEMANTIC_UNQUALIFIED_COLUMN_NO |
| neutralization-chains | INSERT_TARGET_THEN_WITH > SELECT_WHERE_WITHOUT_FROM > OTHER_SYNTAX | `minos/products/campus/transformations/union_fd_adb_insert_quality_gates_metric.sql` | 020-INSERT_TARGET_THEN_WITH_SELECT_WHERE_WITHOUT_FROM_OTHER_SYNTAX |
| neutralization-chains | INSERT_TARGET_THEN_WITH > SELECT_WHERE_WITHOUT_FROM > OTHER_SYNTAX | `minos/products/campus/transformations/union_fd_adb_insert_quality_gates_metric_mismatch.sql` | 021-INSERT_TARGET_THEN_WITH_SELECT_WHERE_WITHOUT_FROM_OTHER_SYNTAX |
| neutralization-chains | INSERT_TARGET_THEN_WITH > SELECT_WHERE_WITHOUT_FROM > SEMANTIC:QUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIAS | `minos/products/campus/transformations/union_fd_adb_numeric_insert_into_quality_gates_metric.sql` | 022-INSERT_TARGET_THEN_WITH_SELECT_WHERE_WITHOUT_FROM_SEMANTIC_QUALIFIED_COLUMN_NOT_ |
| neutralization-chains | ARRAY_CONSTRUCTOR > ARRAY_TYPE_CAST > PSQL_VARIABLE | `redash/utils/sync_managed_groups.sql` | 023-ARRAY_CONSTRUCTOR_ARRAY_TYPE_CAST_PSQL_VARIABLE |
| neutralization-chains | ARRAY_CONSTRUCTOR > ARRAY_TYPE_CAST > PSQL_VARIABLE | `redash/utils/sync_managed_groups.sql` | 024-ARRAY_CONSTRUCTOR_ARRAY_TYPE_CAST_PSQL_VARIABLE |
| neutralization-chains | ARRAY_CONSTRUCTOR > ARRAY_TYPE_CAST > PSQL_VARIABLE | `redash/utils/sync_managed_groups.sql` | 025-ARRAY_CONSTRUCTOR_ARRAY_TYPE_CAST_PSQL_VARIABLE |
| neutralization-chains | ARRAY_CONSTRUCTOR > ARRAY_TYPE_CAST > PSQL_VARIABLE | `redash/utils/sync_managed_groups.sql` | 026-ARRAY_CONSTRUCTOR_ARRAY_TYPE_CAST_PSQL_VARIABLE |
| neutralization-chains | CAST_IN_VALUES > SEMANTIC:UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES | `minos/data_tests/testing_alerts_cases.sql` | 027-CAST_IN_VALUES_SEMANTIC_UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES |
| neutralization-chains | SELECT_WHERE_WITHOUT_FROM > OTHER_SYNTAX | `minos/data_tests/testing_backfill_logic.sql` | 028-SELECT_WHERE_WITHOUT_FROM_OTHER_SYNTAX |
| neutralization-chains | STRING_LITERAL_BACKSLASH > SUBSTRING_FROM | `minos/products/aps/transformations/insert_into_aps_eabcourselkp.sql` | 029-STRING_LITERAL_BACKSLASH_SUBSTRING_FROM |
| neutralization-chains | AGGREGATE_DISTINCT > POSTFIX_NOTNULL | `minos/products/aps/transformations/insert_into_aps_gdcourse.sql` | 030-AGGREGATE_DISTINCT_POSTFIX_NOTNULL |
| neutralization-chains | SELECT_WHERE_WITHOUT_FROM > SEMANTIC:UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES | `minos/products/aps/transformations/insert_into_quality_gates_metric_datadecrease_and_mismatch.sql` | 031-SELECT_WHERE_WITHOUT_FROM_SEMANTIC_UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES |
| neutralization-chains | POSTFIX_NOTNULL > AGGREGATE_ORDER_BY | `minos/products/aps/transformations/update_aps_gdcourse_section_day_time.sql` | 032-POSTFIX_NOTNULL_AGGREGATE_ORDER_BY |
| neutralization-chains | AT_TIME_ZONE > SEMANTIC:INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH | `minos/products/campus/transformations/13_insert_gdappointments.sql` | 033-AT_TIME_ZONE_SEMANTIC_INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH |
| neutralization-chains | JSON_OPERATOR > DISTINCT_ON | `minos/products/campus/transformations/29_02_update_gdstudents_firstterm.sql` | 034-JSON_OPERATOR_DISTINCT_ON |
| neutralization-chains | DISTINCT_ON > SEMANTIC:DUPLICATE_INTERFACE_COLUMNS | `minos/products/campus/transformations/30_1_insert_gdsgstudentbyterm.sql` | 035-DISTINCT_ON_SEMANTIC_DUPLICATE_INTERFACE_COLUMNS |
| neutralization-chains | INSERT_TARGET_THEN_WITH > AT_TIME_ZONE | `minos/products/campus/transformations/87_insert_dsappointments.sql` | 036-INSERT_TARGET_THEN_WITH_AT_TIME_ZONE |
| neutralization-chains | SELECT_WHERE_WITHOUT_FROM > SEMANTIC:INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH | `minos/products/campus/transformations/ir_insert_eabmajormaplkp_dummyvalue.sql` | 037-SELECT_WHERE_WITHOUT_FROM_SEMANTIC_INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH |
| neutralization-chains | INSERT_TARGET_THEN_WITH > STRING_AGG_AS_WINDOW | `minos/products/campus/transformations/ir_insert_gdstudents.sql` | 038-INSERT_TARGET_THEN_WITH_STRING_AGG_AS_WINDOW |
| neutralization-chains | INSERT_TARGET_THEN_WITH > SEMANTIC:DUPLICATE_INTERFACE_COLUMNS | `minos/products/campus/transformations/ir_insert_gdstudentsbyterm_termconfiguration.sql` | 039-INSERT_TARGET_THEN_WITH_SEMANTIC_DUPLICATE_INTERFACE_COLUMNS |
| neutralization-chains | PARENTHESIZED_JOIN > OTHER_SYNTAX | `minos/products/campus/transformations/rm_insert_riskmodelstd.sql` | 040-PARENTHESIZED_JOIN_OTHER_SYNTAX |
| neutralization-chains | INSERT_TARGET_THEN_WITH > SEMANTIC:INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH | `minos/products/transfer/transformations/27.sql` | 041-INSERT_TARGET_THEN_WITH_SEMANTIC_INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH |
| neutralization-chains | VARIABLE_AS_QUALIFIER > VARIABLE_IN_QUALIFIED_NAME | `pas_ad_hoc_scripts/SQL/reset_sequences.sql` | 042-VARIABLE_AS_QUALIFIER_VARIABLE_IN_QUALIFIED_NAME |
| neutralization-chains | VARIABLE_AS_QUALIFIER > SEMANTIC:QUALIFIED_COLUMN_NOT_FOUND_IN_TABLE | `platform_analytics/ds_aps/sql/benchmarking_push_sql_templates/app_benchmarking_facultycoursecredit.sql` | 043-VARIABLE_AS_QUALIFIER_SEMANTIC_QUALIFIED_COLUMN_NOT_FOUND_IN_TABLE |
| neutralization-chains | KEYWORD_AS_IDENTIFIER > PSQL_VARIABLE | `platform_analytics/resources/sql/downtime_impact_schedules_9am_1pm.sql` | 044-KEYWORD_AS_IDENTIFIER_PSQL_VARIABLE |
| neutralization-chains | AT_TIME_ZONE > AGGREGATE_FILTER | `platform_analytics/resources/sql/job_duration_and_schedules.sql` | 045-AT_TIME_ZONE_AGGREGATE_FILTER |

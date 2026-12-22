-- root_cause: TRIM_WITHOUT_FROM
-- path: minos/products/aps/transformations/update_aps_eabacademicyearlkp_dm_eab_academic_year_academic_year_code.sql
-- lines: 4-14
-- statement_kind: UPDATE
-- primary: REPORT_ERROR @ 7:74 token=)
-- message: Line 7:74 - unexpected input: ')' in rule script: SELECT trim(both (regexp_split_to_table(source_field_value, ','))) as source_field_value
-- blocker_chain: TRIM_WITHOUT_FROM
-- residual:  (PASS)
UPDATE aps_eabacademicyearlkp config
SET eab_academic_year = datamap.transformed_field_value
FROM (
         SELECT trim(both (regexp_split_to_table(source_field_value, ','))) as source_field_value
              , transformed_field_value
         FROM pa_configurations_configdatamapping
         WHERE source_field = 'academic_year_code'
           AND transformed_field = 'eab_academic_year'
           AND product = 'APS'
     ) datamap
WHERE config.academic_year_code = datamap.source_field_value;
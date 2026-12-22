-- root_cause: AGGREGATE_ORDER_BY
-- path: minos/products/aps/transformations/update_ds_aps_eabdepartment_department_code.sql
-- lines: 1-9
-- statement_kind: UPDATE
-- primary: REPORT_ERROR @ 3:79 token=ORDER
-- message: Line 3:79 - unexpected input: 'ORDER' in rule script: FROM (SELECT eab_department_name, array_to_string(array_agg(department_code ORDER BY department_code),', ') department_code
-- blocker_chain: AGGREGATE_ORDER_BY
-- residual:  (PASS)
UPDATE  ds_aps_eabdepartment
SET     department_code = a.department_code
FROM    (SELECT eab_department_name, array_to_string(array_agg(department_code ORDER BY department_code),', ') department_code
         FROM (
          SELECT DISTINCT eab_department_name, department_code
          FROM aps_gddepartment) aps_gddepartment
        GROUP BY eab_department_name
        ) a
WHERE   ds_aps_eabdepartment.eab_department_name = a.eab_department_name;
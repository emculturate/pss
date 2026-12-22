-- root_cause: PG_DO_BLOCK
-- path: minos/products/campus/transformations/union_fd_adb_delete_eabstudentgraduationevent.sql
-- lines: 2-13
-- statement_kind: DO
-- primary: REPORT_ERROR @ 2:0 token=DO
-- message: Line 2:0 - unexpected input: 'DO' in rule script: DO
-- blocker_chain: PG_DO_BLOCK
-- residual: PG_DO_BLOCK (FAIL)
DO
$do$
    BEGIN
        IF
                1 = (SELECT value
                     FROM pa_configurations_configthreshold
                     WHERE rule_type = 'IR_GRADUATION_FULL_REPLACE'
                       AND product = 'CAMPUS') THEN
            TRUNCATE adb_eabstudentgraduationevent;
        END IF;
    END
$do$

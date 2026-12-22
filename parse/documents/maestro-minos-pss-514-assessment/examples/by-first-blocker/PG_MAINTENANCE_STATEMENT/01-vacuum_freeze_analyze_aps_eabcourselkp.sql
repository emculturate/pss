-- root_cause: PG_MAINTENANCE_STATEMENT
-- path: minos/products/aps/transformations/vacuum_freeze_analyze_aps_eabcourselkp.sql
-- lines: 1-1
-- statement_kind: VACUUM
-- primary: REPORT_ERROR @ 1:0 token=VACUUM
-- message: Line 1:0 - unexpected input: 'VACUUM' in rule script: VACUUM FREEZE ANALYZE aps_eabcourselkp
-- blocker_chain: PG_MAINTENANCE_STATEMENT
-- residual: PG_MAINTENANCE_STATEMENT (FAIL)
VACUUM FREEZE ANALYZE aps_eabcourselkp;
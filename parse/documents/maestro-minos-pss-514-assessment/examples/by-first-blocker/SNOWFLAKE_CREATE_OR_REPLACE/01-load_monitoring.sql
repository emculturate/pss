-- root_cause: SNOWFLAKE_CREATE_OR_REPLACE
-- path: analytics_load_monitoring/load_monitoring/load_monitoring.sql
-- lines: 1-4
-- statement_kind: CREATE
-- primary: REPORT_ERROR @ 1:7 token=OR
-- message: Line 1:7 - unexpected input: 'OR' in rule script: CREATE OR REPLACE TASK LKP_JT_DESC_TRUNCATE
-- blocker_chain: SNOWFLAKE_CREATE_OR_REPLACE
-- residual: SNOWFLAKE_CREATE_OR_REPLACE (FAIL)
CREATE OR REPLACE TASK LKP_JT_DESC_TRUNCATE
WAREHOUSE='LOAD_MONITORING_WH'
AS
TRUNCATE JOBTYPE_DESCRIPTION;
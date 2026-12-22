-- root_cause: SEMANTIC:QUALIFIED_COLUMN_NOT_FOUND_IN_TABLE
-- path: analytics_load_monitoring/load_monitoring/APS_insert_missed_records_aps_data_loads_in_dataset_jobs.sql
-- lines: 3-23
-- statement_kind: INSERT
-- primary: QUALIFIED_COLUMN_NOT_FOUND_IN_TABLE @ 23:52 token=bundle_id
-- message: Statement 1 (l:23): Source Table not found for Column 'bundle_id' at (l:23 c:52). No alias or table called 'a'.
-- blocker_chain: SEMANTIC:QUALIFIED_COLUMN_NOT_FOUND_IN_TABLE
-- residual: SEMANTIC:QUALIFIED_COLUMN_NOT_FOUND_IN_TABLE (FAIL)
INSERT INTO dataset_jobs
( product
, member_schema
, bundle_id
, bundle_status
, transformed_date
, job_type
, bundle_message)
SELECT product
     , member_schema
     , bundle_id
     , bundle_status
     , transformed_date
     , '14'          AS job_type
     , 'insertedrec' AS bundle_message
FROM dataset_jobs a
WHERE job_type = '36'
  AND product = 'APS'
  AND bundle_message = 'configuration'
  AND bundle_id IS NOT null
  AND NOT EXISTS(SELECT 1 FROM dataset_jobs b WHERE a.bundle_id = b.bundle_id AND b.job_type = '14');
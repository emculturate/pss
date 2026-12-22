-- root_cause: SEMANTIC:DUPLICATE_INTERFACE_COLUMNS
-- path: analytics_load_monitoring/load_monitoring/APS_insert_broken_E2E_jobs_in_dataset_jobs.sql
-- lines: 3-33
-- statement_kind: INSERT
-- primary: DUPLICATE_INTERFACE_COLUMNS @ 16:7 token=job_id,job_id
-- message: Statement 1 (l:16): Duplicate interface columns defined: job_id at (l:16 c:7) and job_id at (l:19 c:7).
-- blocker_chain: SEMANTIC:DUPLICATE_INTERFACE_COLUMNS
-- residual: SEMANTIC:DUPLICATE_INTERFACE_COLUMNS (FAIL)
INSERT INTO dataset_jobs
( product
, member_schema
, job_type
, job_id
, job_status
, start_time
, bundle_id
, bundle_message
, transformed_date)
SELECT 'APS'
     , member_schema
     , '999'
     , job_id
     , 'ERROR'
     , pip.scheduled_time
     , job_id
     , 'missing log'
     , pip.transformed_date
FROM dataset_jobgroup PIP
WHERE pip.product = 'APS'
  AND NOT EXISTS(SELECT 1
                 FROM dataset_jobs a
                 WHERE a.member_schema = pip.member_schema
                   AND a.bundle_id = pip.job_id
                   AND a.job_type = '7')
  AND NOT EXISTS(SELECT 1
                 FROM dataset_jobs a
                 WHERE a.member_schema = pip.member_schema
                   AND a.bundle_id = pip.job_id
                   AND bundle_status IS NOT NULL);
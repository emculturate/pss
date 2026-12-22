-- root_cause: WITHIN_GROUP_LISTAGG
-- path: analytics_load_monitoring/load_monitoring/APS_update_success_bundle_status_for_missed_panto_loads_in_dataset_jobs.sql
-- lines: 3-24
-- statement_kind: UPDATE
-- primary: REPORT_ERROR @ 11:53 token=,
-- message: Line 11:53 - unexpected input: ',' in rule script: , listagg(DISTINCT job_type::text, ', ') within GROUP (ORDER BY job_type::text) AS joblist
-- blocker_chain: WITHIN_GROUP_LISTAGG
-- residual:  (PASS)
UPDATE dataset_jobs dj
SET bundle_status = CASE
                        WHEN c.job_status = 'SUCCESS' AND dateadd(hours, 24, c.start_time) >= k.end_time THEN 'SUCCESS'
                        ELSE 'Complete with Stale Data' END
FROM dataset_jobs c
         JOIN (SELECT bundle_id
                    , member_schema
                    , max(end_time)                                                                 AS end_time
                    , listagg(DISTINCT job_type::text, ', ') within GROUP (ORDER BY job_type::text) AS joblist
               FROM dataset_jobs
               WHERE product = 'APS'
                 AND job_type IN ('36', '7')
                 AND job_status = 'SUCCESS'
               GROUP BY 1, 2) k
              ON k.bundle_id = c.bundle_id
                  AND c.member_schema = k.member_schema
                  AND k.joblist ilike '%36, 7%'
                  AND c.bundle_message ilike '%insertedrec%'
WHERE dj.bundle_id = c.bundle_id
  AND dj.member_schema = c.member_schema
  AND dj.product = 'APS'
  AND dj.bundle_status IS null;
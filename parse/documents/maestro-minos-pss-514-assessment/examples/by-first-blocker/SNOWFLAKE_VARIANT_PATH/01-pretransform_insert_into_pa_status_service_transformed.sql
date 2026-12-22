-- root_cause: SNOWFLAKE_VARIANT_PATH
-- path: analytics_load_monitoring/load_monitoring/pretransform_insert_into_pa_status_service_transformed.sql
-- lines: 5-75
-- statement_kind: INSERT
-- primary: REPORT_ERROR @ 27:67 token=.
-- message: Line 25:67 - unexpected input: '.' in rule script: COALESCE(document:job_id, document:document.job_id),
-- blocker_chain: SNOWFLAKE_VARIANT_PATH
-- residual: SNOWFLAKE_VARIANT_PATH (FAIL)
INSERT INTO pa_status_service_transformed ( id
                                          , job_type
                                          , job_status
                                          , member_schema
                                          , created_at
                                          , job_id
                                          , bundle_id
                                          , start_time
                                          , end_time
                                          , product
                                          , product_job
                                          , doc_message
                                          , project_id
                                          , scheduled
                                          , schedule_time
                                          , group_name)
SELECT DISTINCT id,
                job_type,
                status_type,
                member_schema,
                convert_timezone('UTC', 'America/New_York', created_at),
                COALESCE(
                        COALESCE(document:job_id, document:document.job_id),
                        COALESCE(document :maestro_job_id, document :document.maestro_job_id),
                        split_part(COALESCE(document:s3_path, document:document.s3_path), '/', 6)) as job_id,
                COALESCE(CASE
                             WHEN job_type = '17' THEN
                                 split_part(COALESCE(document:s3_path, document:document.s3_path), '/', 6) end,
                         document :bundle_id, document :document.bundle_id,
                         CASE WHEN job_type = '23' THEN document:maestro_job_id end)               as bundle_id,
                CASE
                    WHEN job_type = '23' THEN convert_timezone('UTC', 'America/New_York'
                        , document:start_timestamp)::timestamp_ntz
                    else COALESCE(document :start_timestamp: :timestamp_ntz,
                                  document :document.start_timestamp ::timestamp_ntz) end          as start_timestamp,
                CASE
                    WHEN job_type = '23'
                        THEN convert_timezone('UTC', 'America/New_York', document:end_timestamp::timestamp_ntz)
                    else COALESCE(document :end_timestamp: :timestamp_ntz,
                                  document :document.end_timestamp ::timestamp_ntz) end            as end_timestamp,
                UPPER(COALESCE(document :product_name, document :document.product_name,
                               document :product))                                                 as product_name,
                CASE
                    WHEN job_type = '34' THEN replace(document:document.product_job, '"', '')
                    END                                                                            as product_job,
                CASE
                    WHEN job_type = '34' THEN substr(COALESCE(document:document.message, document:load_status),
                                                     0, 255)
                    WHEN job_type in ('36', '23') THEN COALESCE(document:document.group_name, document:group_name)
                    WHEN job_type in ('17', '14')
                        THEN document:table
                    WHEN job_type = '7' THEN 'Gooddata export'
                    WHEN job_type = '33' THEN COALESCE(document:document.message, 'Quality Gates')
                    WHEN job_type = '12' THEN COALESCE(document:document.message, document:document: result)
                    end
                                                                                                   as doc_message,
                COALESCE(document:project_id, document:document.project_id)                        as project_id,
                CASE
                    WHEN job_type = '34' THEN (CASE
                                                   WHEN document:document.scheduled = true THEN 'Scheduled Job'
                                                   WHEN document:document.scheduled = false THEN 'Adhoc Job' END)
                    END
                                                                                                   as scheduled,
                CASE
                    WHEN job_type = '34' AND document:document.scheduled = true THEN
                        CONCAT((replace(document:document.scheduled_time, '"', '')), ' EST')
                    WHEN job_type = '34' AND document:document.scheduled = false THEN 'Not Scheduled'
                    END
                                                                                                   as schedule_time,
                document:document.group_name                                                       AS group_name
FROM pa_status_entry_stg;
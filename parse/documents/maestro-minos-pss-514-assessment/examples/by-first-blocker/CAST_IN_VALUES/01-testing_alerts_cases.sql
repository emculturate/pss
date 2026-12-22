-- root_cause: CAST_IN_VALUES
-- path: minos/data_tests/testing_alerts_cases.sql
-- lines: 18-279
-- statement_kind: WITH
-- primary: REPORT_ERROR @ 49:58 token=::
-- message: Line 49:58 - unexpected input: '::' in rule script: VALUES ('TERM1', '2018-05-20 00:00:00.000000'::timestamp, '2018-08-30 00:00:00.000000'::timestamp)
-- blocker_chain: CAST_IN_VALUES > SEMANTIC:UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES
-- residual: SEMANTIC:UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES (FAIL)
WITH ds_campus_gdstudentsbyterm AS (
    SELECT column1 AS student_hash_id
         , column2 AS term_id
         , column3 AS studentbyterm_key
    FROM (
             VALUES ('A', 'TERM1', 'ATERM1')

                  , ('A', 'TERM2', 'ATERM2')

                  , ('A', 'TERM2', 'AXYZTERM2')

                  , ('B', 'TERM1', 'BTERM1')

                  , ('C', 'TERM3', 'CTERM3')
         ) AS raw_values
)
   , ds_campus_gdstudents AS (
    SELECT column1 AS student_hash_id
    FROM (
             VALUES ('A')

                  , ('B')

                  , ('C')
         ) AS raw_values
)
   , ds_campus_gdterm AS (
    SELECT column1 AS term_id,
           column2 AS academic_start_dt,
           column3 AS academic_end_dt
    FROM (
             VALUES ('TERM1', '2018-05-20 00:00:00.000000'::timestamp, '2018-08-30 00:00:00.000000'::timestamp)

                  , ('TERM2', '2021-01-15 00:00:00.000000'::timestamp, '2021-04-25 00:00:00.000000'::timestamp)

                  , ('TERM3', '2023-01-01 00:00:00.000000'::timestamp, '2023-04-10 00:00:00.000000'::timestamp)

                  , ('TERM4', '2023-09-06 00:00:00.000000'::timestamp, '2023-12-22 00:00:00.000000'::timestamp)
         ) AS raw_values
)
   , ds_campus_alertsgf AS (
    SELECT column1 AS id,
           column2 AS issued_for_id,
           column3 AS source_created_at
    FROM (
             VALUES ('P', 'A', '2018-06-30 00:00:00.000000'::timestamp)

                  , ('Q', 'A', '2021-02-18 00:00:00.000000'::timestamp)

--                   , ('R', 'A', '2021-02-18 00:00:00.000000'::timestamp) -- comment out to test same student in the same term having multiple alerts

                  , ('S', 'B', '2018-07-03 00:00:00.000000'::timestamp)

         ) AS raw_values
)
/* alert_id in ds_campus_casesgf table may or may not be populated, hence adding both test cases */
   , ds_campus_casesgf AS (
    SELECT column1 AS id,
           column2 AS opened_for_id,
           column3 AS closed_by_id,
           column4 AS source_created_at,
           column5 AS alert_id
    FROM (
             VALUES ('W', 'A', 'J', '2018-06-25 00:00:00.000000'::timestamp, 'P')

                  , ('X', 'A', NULL, '2021-02-10 00:00:00.000000'::timestamp, 'Q')

--                   , ('Y', 'A', NULL, '2021-02-10 00:00:00.000000'::timestamp, 'R') -- comment out to test same student in the same term having multiple open cases

                  , ('Z', 'B', NULL, '2018-07-10 00:00:00.000000'::timestamp, NULL)

         ) AS raw_values
)
   , ds_campus_alertreasonsgf AS (
    SELECT column1 AS id,
           column2 AS name,
           column3 AS is_active,
           column4 AS alert_type
    FROM (
             VALUES ('1', 'Quick Poll Follow Up', '1', '1')

                  , ('2', 'Academic Coaching Follow Up Needed', '0', '1')

                  , ('3', 'Financial Aid Assistance Needed', '1', NULL)
         ) AS raw_values
)

   , ds_campus_alertreasoncasesgf AS (
    SELECT column1 AS case_id,
           column2 AS alert_reason_id
    FROM (
             VALUES ('W', '1')

--                   , ('W', '2') -- comment out if a member has same case_id tagged to multiple alert_reason_id

                  , ('X', '2')

                  , ('Y', '3')

--                  , ('X', '3')  -- comment out if a member has same alert_reason_id tagged to multiple case_id
         ) AS raw_values
)

   , ds_campus_caseresolutionreasonsgf AS (
    SELECT column1 AS id,
           column2 AS name,
           column3 AS is_active
    FROM (
             VALUES ('1', 'Case referral closed', '1')

                  , ('2', 'Student has withdrawn from course', '0')

                  , ('3', 'Reviewed course expectations with student', '1')
         ) AS raw_values
)

   , ds_campus_caseresolutionreasonscasesgf AS (
    SELECT column1 AS case_id,
           column2 AS case_resolution_reason_id
    FROM (
             VALUES ('W', '1')

--                   , ('W', '2') -- comment out if a member has same case_id tagged to multiple case_resolution_reason_id

                  , ('X', '2')

                  , ('Y', '3')

--                   , ('X', '3')  -- comment out if a member has same case_resolution_reason_id tagged to multiple case_id
         ) AS raw_values
)
SELECT
/* due to possibility of multiple studentbyterm_key per student_id per term_id, using studentbyterm_key in logic below so that the primary key constraint of studentbytermalertcase_key does not throw error */
       CONCAT(studentbyterm_key, alerts.alert_id, cases.case_id)                                                   AS studentbytermalertcase_key,
       students_by_term.studentbyterm_key,
       students_by_term.student_hash_id,
       students_by_term.term_id,
/* when alert_id is null because a student in a term didn't have an alert, hardcode alert_id as 'Have a Case but no Alert' */
       COALESCE(alerts.alert_id::TEXT, 'Have a Case but no Alert')                                                 AS alert_id,
/* when case_id is null because a student in a term didn't have a case, hardcode case_id as 'Have an Alert but no Case' */
       COALESCE(cases.case_id::TEXT, 'Have an Alert but no Case')                                                  AS case_id,
    CASE
        WHEN alerts.alert_id IS NULL THEN 'Have a Case but no Alert'
        WHEN cases.case_id IS NULL THEN 'No Reason provided'
        ELSE ds_campus_alertreasonsgf.name END                    AS alert_reason,
    CASE
        WHEN alerts.alert_id IS NULL THEN 'Have a Case but no Alert'
        WHEN cases.case_id IS NULL THEN 'No Type provided'
        ELSE ds_campus_alertreasonsgf.alert_type::TEXT END        AS alert_type,
    CASE
        WHEN alerts.alert_id IS NULL THEN 'Have a Case but no Alert'
        WHEN cases.case_id IS NULL THEN 'No Active indicator provided'
        ELSE ds_campus_alertreasonsgf.is_active::TEXT END         AS is_alert_active,
    CASE
        WHEN cases.case_id IS NULL THEN 'Have an Alert but no Case'
        ELSE
            COALESCE(ds_campus_caseresolutionreasonsgf.is_active::TEXT, 'No Active indicator provided') END AS is_case_active,
       CASE
           WHEN cases.case_id IS NOT NULL AND cases.closed_by_id IS NOT NULL
               THEN 'Yes'
           WHEN cases.case_id IS NOT NULL
               THEN 'No'
           ELSE 'Have an Alert but no Case' END                   AS is_case_closed,
       CASE
           WHEN cases.closed_by_id IS NOT NULL
               THEN ds_campus_caseresolutionreasonsgf.name
           WHEN cases.case_id IS NULL THEN 'Have an Alert but no Case'
           ELSE 'No Reason provided'
        END                                                       AS case_closed_reason,
       CASE
           WHEN cases.case_id IS NOT NULL AND cases.alert_id IS NULL
               THEN 'Yes'
           WHEN cases.case_id IS NOT NULL
               THEN 'No'
           ELSE 'Have an Alert but no Case' END                   AS is_manual_case,
       CASE
           WHEN cases.case_id IS NOT NULL AND cases.alert_id IS NOT NULL
               THEN 'Yes'
           WHEN cases.case_id IS NOT NULL
               THEN 'No'
           ELSE 'Have an Alert but no Case' END                   AS is_alert_case,

       COALESCE(count_alerts_per_student_per_term, 0)             AS student_alert_count,
/* note: when alert_id is null, student_alert_bucket will be null */
       CASE
           WHEN count_alerts_per_student_per_term >= 6 THEN '>=6'
           ELSE count_alerts_per_student_per_term::TEXT END
                                                                  AS student_alert_bucket,
       CASE
           WHEN count_alerts_per_student_per_term >= 6 THEN 6
           ELSE COALESCE(count_alerts_per_student_per_term, 0) END
                                                                  AS student_alert_bucket_sorting,

       COALESCE(count_open_cases_per_student_per_term, 0)         AS student_open_case_count,
/* note: when case_id is null, student_open_case_bucket will be null
   and when case_id is NOT null but case is closed, student_open_case_bucket will be 0
*/
       CASE
           WHEN closed_by_id IS NOT NULL THEN '0'
           WHEN count_open_cases_per_student_per_term >= 6 Then '>=6'
           ELSE count_open_cases_per_student_per_term::TEXT END
                                                                  AS student_open_case_bucket,
       CASE
           WHEN count_open_cases_per_student_per_term >= 6 Then 6
           ELSE COALESCE(count_open_cases_per_student_per_term, 0) END
                                                                  AS student_open_case_sorting
FROM ds_campus_gdstudentsbyterm AS students_by_term
         JOIN ds_campus_gdstudents AS students
              ON students_by_term.student_hash_id = students.student_hash_id
         JOIN ds_campus_gdterm AS term
              ON students_by_term.term_id = term.term_id
/* due to possibility of multiple studentbyterm_key per student_id per term_id, this subquery helps in getting distinct alert_id count per student_id per term_id */
         LEFT JOIN (SELECT alerts.issued_for_id::text
                         , term_id
                         , alerts.campus_id                                                   AS alert_id
                         , count(alerts.id) OVER (PARTITION BY issued_for_id, term_id) AS count_alerts_per_student_per_term
                    FROM ds_campus_alertsgf AS alerts
                             LEFT JOIN (SELECT term_id
                                            /* Take the day after the previous term ended as the start date (or the term start for the first term) as the lower boundary  */
                                             , COALESCE(
                                lag(academic_end_dt::DATE) OVER (ORDER BY academic_start_dt::DATE) + 1,
                                academic_start_dt::DATE) AS boundary_start_date
                                             , academic_end_dt::DATE
                                        FROM ds_campus_gdterm) AS term_boundaries /* this subquery creates a lookup of date ranges where the start date is after the end of the previous term. */
                                       ON alerts.source_created_at::DATE BETWEEN term_boundaries.boundary_start_date AND term_boundaries.academic_end_dt
                                        ) alerts
                   ON students_by_term.campus_student_user_id = alerts.issued_for_id
                       AND alerts.term_id = term.term_id
/* due to possibility of multiple studentbyterm_key per student_id per term_id, this subquery helps in getting distinct open case_id count per student_id per term_id */
         LEFT JOIN (SELECT cases.opened_for_id::text
                         , term_id
                         , closed_by_id
                         , alert_id
                         , cases.campus_id                                   AS case_id
                         , count(CASE
                                     WHEN closed_by_id IS NULL
                                         THEN cases.id END)
                           OVER (PARTITION BY opened_for_id, term_id) AS count_open_cases_per_student_per_term
                    FROM ds_campus_casesgf AS cases
                             LEFT JOIN (SELECT term_id
                                            /* Take the day after the previous term ended as the start date (or the term start for the first term) as the lower boundary  */
                                             , COALESCE(
                                lag(academic_end_dt::DATE) OVER (ORDER BY academic_start_dt::DATE) + 1,
                                academic_start_dt::DATE) AS boundary_start_date
                                             , academic_end_dt::DATE
                                        FROM ds_campus_gdterm) AS term_boundaries /* this subquery creates a lookup of date ranges where the start date is after the end of the previous term. */
                                       ON cases.source_created_at::DATE BETWEEN term_boundaries.boundary_start_date AND term_boundaries.academic_end_dt
                                        ) cases
                   ON students_by_term.campus_student_user_id = cases.opened_for_id
                       AND cases.term_id = term.term_id
         LEFT JOIN ds_campus_alertreasoncasesgf
                   ON ds_campus_alertreasoncasesgf.case_id = cases.case_id
         LEFT JOIN ds_campus_alertreasonsgf
                   ON ds_campus_alertreasonsgf.campus_id = ds_campus_alertreasoncasesgf.alert_reason_id
         LEFT JOIN ds_campus_caseresolutionreasonscasesgf
                   ON ds_campus_caseresolutionreasonscasesgf.case_id = cases.case_id
         LEFT JOIN ds_campus_caseresolutionreasonsgf
                   ON ds_campus_caseresolutionreasonsgf.campus_id =
                      ds_campus_caseresolutionreasonscasesgf.case_resolution_reason_id
/* this will filter out student-term records where both alert_id and case_id are NULL */
WHERE cases.case_id IS NOT NULL
   OR alerts.alert_id IS NOT NULL;
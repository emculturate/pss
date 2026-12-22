-- root_cause: JSON_OPERATOR
-- path: minos/products/campus/transformations/29_02_update_gdstudents_firstterm.sql
-- lines: 2-35
-- statement_kind: UPDATE
-- primary: REPORT_ERROR @ 7:38 token=->
-- message: Line 7:38 - unexpected input: '->' in rule script: SELECT data_json ->> 'cat-first_term_source' FROM ds_campus_configsconfiggr
-- blocker_chain: JSON_OPERATOR > DISTINCT_ON
-- residual:  (PASS)
UPDATE ds_campus_gdstudents
SET
    sg_first_registered_term =
        CASE
            WHEN (
                     SELECT data_json ->> 'cat-first_term_source' FROM ds_campus_configsconfiggr
                 ) = 'cat.FirstTermFeed'
                THEN coalesce((
                                  SELECT DISTINCT ON (ds_campus_gdstudents.greendale_student_id)
                                      b.academic_period_desc
                                  FROM ds_campus_gdsgfirstterm a
                                     , ds_campus_gdterm        b
                                  WHERE a.term_id = b.term_id
                                    AND ds_campus_gdstudents.greendale_student_id = a.greendale_student_id
                                    AND a.first_term_type = 'first_term_feed'
                                  ORDER BY ds_campus_gdstudents.greendale_student_id
                                    ,      ds_campus_gdstudents.student_active_indicator DESC
                              ), 'Not Assigned')
            WHEN (
                     SELECT data_json ->> 'cat-first_term_source' FROM ds_campus_configsconfiggr
                 ) = 'cat.FirstTerm'
                THEN coalesce((
                                  SELECT DISTINCT ON (ds_campus_gdstudents.greendale_student_id)
                                      b.academic_period_desc
                                  FROM ds_campus_gdsgfirstterm a
                                     , ds_campus_gdterm        b
                                  WHERE a.term_id = b.term_id
                                    AND ds_campus_gdstudents.greendale_student_id = a.greendale_student_id
                                    AND a.first_term_type = 'first_term'
                                  ORDER BY ds_campus_gdstudents.greendale_student_id
                                    ,      ds_campus_gdstudents.student_active_indicator DESC
                              ), 'Not Assigned')
            ELSE 'Not Assigned'
            END;
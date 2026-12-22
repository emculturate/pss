-- root_cause: AGGREGATE_FILTER
-- path: minos/data_tests/validate_the_all_withdrawn.sql
-- lines: 19-49
-- statement_kind: WITH
-- primary: REPORT_ERROR @ 23:20 token=FILTER
-- message: Line 11:20 - unexpected input: 'FILTER' in rule script: HAVING COUNT(*) FILTER ( WHERE registered_ind = 'Y' ) = 0
-- blocker_chain: AGGREGATE_FILTER
-- residual:  (PASS_WITH_FINDINGS)
WITH no_registered_courses AS (
    SELECT student_id, term_id
    FROM adb_unionstudentcourseterm
    GROUP BY student_id, term_id
    HAVING COUNT(*) FILTER ( WHERE registered_ind = 'Y' ) = 0
)
    SELECT student_by_course_by_term.student_id
         , student_by_course_by_term.term_id
        , student_by_course_by_term.registered_ind
        , student_by_course_by_term.registration_status_cd
        , registration_status_desc
        , registration_status_lkp.registration_status_id
        , student_by_course_by_term.grade_cd
    FROM adb_unionstudentcourseterm AS student_by_course_by_term
        INNER JOIN  ds_campus_gdstudentsbyterm AS student_by_term
            ON    student_by_course_by_term.student_id = student_by_term.foundation_student_id
            AND student_by_course_by_term.term_id = student_by_term.term_id
        INNER JOIN no_registered_courses
            ON student_by_course_by_term.student_id = no_registered_courses.student_id
            AND student_by_course_by_term.term_id = no_registered_courses.term_id
    AND student_by_course_by_term.term_id = student_by_term.term_id
    LEFT JOIN ds_campus_institutionregistrationstatuslkpfd AS registration_status_lkp
        ON registration_status_lkp.registration_status_cd = student_by_course_by_term.registration_status_cd
    WHERE student_by_term.registered_ind = 'No'
    AND /* CPP */ case when current_schema() = 'cpp' THEN grade_cd = 'W'
        /* FIU, Samford (default) */ WHEN current_schema in ('fiu', 'samford') THEN registration_status_lkp.registration_status_id = 'WITHDRAWN'
        /* GSU  had this issue where they have a status called 'WN' - Withdrawal Never Attended  */ WHEN current_schema in ( 'gsu') THEN registration_status_lkp.registration_status_id = 'WITHDRAWN' AND student_by_course_by_term.registration_status_cd <> 'WN' /* This would actually NOT change anything, which is fine because they haven't been complaining about it which means the registered ind is fine? */
        END
    AND true
-- AND <include_registered_gdstudentmajorbyterm>
--     AND <student_term_withdraw_from_courses>

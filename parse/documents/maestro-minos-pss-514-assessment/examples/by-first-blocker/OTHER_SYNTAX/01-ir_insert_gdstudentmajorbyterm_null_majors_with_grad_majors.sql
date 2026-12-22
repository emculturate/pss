-- root_cause: OTHER_SYNTAX
-- path: minos/products/campus/transformations/ir_insert_gdstudentmajorbyterm_null_majors_with_grad_majors.sql
-- lines: 5-123
-- statement_kind: WITH
-- primary: REPORT_ERROR @ 39:16 token=FROM
-- message: Line 39:16 - unexpected input: 'FROM' in rule script: FROM adb_unionstudent
-- blocker_chain: OTHER_SYNTAX
-- residual: OTHER_SYNTAX (FAIL)
WITH student_by_term_population AS (

    SELECT
        student_id
        , term_id
        , registered_ind
        , min_term_start_date
    FROM (
        SELECT
            student_in_progress_term.student_id
            , student_in_progress_term.term_id
            , student_in_progress_term.registered_ind
            , standard_term.start_date
            , MIN(
                TO_DATE(
                    CASE
                        /*
                         global_ir_include_registered_gdstudentmajorbyterm, configured in Maestro, is a parameter which accepts valid sql
                         condition like registered_ind = 'Y' or registered_ind in ('Y','N')
                         */
                        WHEN <global_ir_include_registered_gdstudentmajorbyterm> AND lifetime_attempted_credits > 0 THEN standard_term.start_date
                    END
                ,'YYYYMMDD')) OVER (PARTITION BY student_id) AS min_term_start_date
        FROM adb_unionstudentprogressterm AS student_in_progress_term
        INNER JOIN adb_unionstandardterm AS standard_term
            ON student_in_progress_term.term_id = standard_term.term_id) get_min_start_date
    /*
     Get students for all the valid terms identified based on the min term rank from standard term table
     */
    WHERE min_term_start_date >=
          (SELECT term_start_date FROM adb_gdterm WHERE term_rank_number = 1)
        AND
            EXISTS (
                SELECT
                FROM adb_unionstudent
                WHERE get_min_start_date.student_id = adb_unionstudent.student_id
                    AND coalesce(adb_unionstudent.student_admit_cd,'') NOT IN (<global_filter_student_admit_cd>)
              )

)

, update_student_enrollment_information AS (

    SELECT
        student_by_term_population.student_id
        , student_by_term_population.term_id
        , student_by_term_population.registered_ind
    FROM student_by_term_population
    LEFT JOIN adb_unionstudentmajorterm AS null_majors_student_enrollment_information
        ON student_by_term_population.student_id = null_majors_student_enrollment_information.student_id
            AND student_by_term_population.term_id = null_majors_student_enrollment_information.term_id
    LEFT JOIN adb_unionstandardterm
        ON student_by_term_population.term_id = adb_unionstandardterm.term_id
    WHERE to_date(adb_unionstandardterm.start_date,'YYYYMMDD') >= student_by_term_population.min_term_start_date
        AND null_majors_student_enrollment_information.major_cd IS NULL

)

INSERT INTO adb_gdstudentmajorbyterm (
                                      studentmajorbyterm_key
                                      , studentbyterm_key
                                      , student_id
                                      , term_id
                                      , registered_ind
                                      , undeclared_ind
                                      , major_cd
                                      , major_name
                                      , college_cd
                                      , college_name
                                      , degree_cd
                                      , degree_name
                                      , concentration_cd
                                      , concentration_name
                                      , grad_term_id
                                      , grad_term
                                      , grad_major_cd
                                      , grad_major
                                      , grad_college_cd
                                      , grad_college
                                      , grad_degree_cd
                                      , grad_degree
                                    )

SELECT
        ARRAY_TO_STRING(ARRAY[
            student_id
            , term_id
            , 'Missing Value'
            , 'Missing Value'
            , 'Missing Value'
            , 'Missing Value'
            , NULL
            , NULL
            , NULL
            , NULL], '$') AS studentmajorbyterm_key
        , ARRAY_TO_STRING(ARRAY[
            student_id
            , term_id], '$') AS studentbyterm_key
        , student_id
        , term_id
        , registered_ind
        , 'Y' AS undeclared_ind
        , 'Missing Value' AS major_cd
        , 'Missing Value' AS major_name
        , 'Missing Value' AS college_cd
        , 'Missing Value' AS college_name
        , 'Missing Value' AS degree_cd
        , 'Missing Value' AS degree_name
        , 'Missing Value' AS concentration_cd
        , 'Missing Value' AS concentration_name
        , NULL AS grad_term_id
        , NULL AS grad_term
        , NULL AS grad_major_cd
        , NULL AS grad_major
        , NULL AS grad_college_cd
        , NULL AS grad_college
        , NULL AS grad_degree_cd
        , NULL AS grad_degree
    FROM update_student_enrollment_information;
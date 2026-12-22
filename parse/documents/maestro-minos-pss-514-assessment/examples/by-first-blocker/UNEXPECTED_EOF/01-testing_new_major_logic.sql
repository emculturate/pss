-- root_cause: UNEXPECTED_EOF
-- path: minos/data_tests/testing_new_major_logic.sql
-- lines: 986-1129
-- statement_kind: WITH
-- primary: REPORT_ERROR @ 1130:0 token=<EOF>
-- message: Line 148:0 - unexpected input: '<EOF>' in rule script: <EOF>
-- blocker_chain: UNEXPECTED_EOF
-- residual: UNEXPECTED_EOF (FAIL)
WITH legacy_studentmajors AS (
    SELECT student_id,
           term_id,
           NULLIF(TRIM(major_cd), '')         AS raw_major_code,
           NULLIF(TRIM(college_cd), '')       AS raw_college_code,
           NULLIF(TRIM(degree_cd), '')        AS raw_degree_code,
           NULLIF(TRIM(concentration_cd), '') AS raw_concentration_code
    FROM adb_unionstudentmajorterm
    WHERE NULLIF(TRIM(major_cd), '') IS NOT NULL
    UNION ALL
    SELECT student_id,
           term_id,
           NULLIF(TRIM(major_cd_2), '')         AS raw_major_code,
           NULLIF(TRIM(college_cd_2), '')       AS raw_college_code,
           NULLIF(TRIM(degree_cd_2), '')        AS raw_degree_code,
           NULLIF(TRIM(concentration_cd_2), '') AS raw_concentration_code
    FROM adb_unionstudentmajorterm
    WHERE NULLIF(TRIM(major_cd_2), '') IS NOT NULL
      AND
      ---Place holder of string -99 since null values cannot be compared
        (COALESCE(degree_cd, '-99') != COALESCE(degree_cd_2, '-99') OR
         COALESCE(college_cd, '-99') != COALESCE(college_cd_2, '-99') OR
         COALESCE(major_cd, '-99') != COALESCE(major_cd_2, '-99') OR
         COALESCE(concentration_cd, '-99') != COALESCE(concentration_cd_2, '-99'))
    UNION ALL
    SELECT adb_unionstudentmajorterm.student_id,
           adb_unionstudentmajorterm.term_id,
           NULLIF(TRIM(major_cd_3), '')         AS raw_major_code,
           NULLIF(TRIM(college_cd_3), '')       AS raw_college_code,
           NULLIF(TRIM(degree_cd_3), '')        AS raw_degree_code,
           NULLIF(TRIM(concentration_cd_3), '') AS raw_concentration_code
    FROM adb_unionstudentmajorterm
    WHERE NULLIF(TRIM(major_cd_3), '') IS NOT NULL
      AND (COALESCE(degree_cd, '-99') != COALESCE(degree_cd_3, '-99') OR
           COALESCE(college_cd, '-99') != COALESCE(college_cd_3, '-99') OR
           COALESCE(major_cd, '-99') != COALESCE(major_cd_3, '-99') OR
           COALESCE(concentration_cd, '-99') != COALESCE(concentration_cd_3, '-99')
               AND (COALESCE(degree_cd_2, '-99') != COALESCE(degree_cd_3, '-99') OR
                    COALESCE(college_cd_2, '-99') != COALESCE(college_cd_3, '-99') OR
                    COALESCE(major_cd_2, '-99') != COALESCE(major_cd_3, '-99') OR
                    COALESCE(concentration_cd, '-99') != COALESCE(concentration_cd_3, '-99')))
    UNION ALL
    SELECT student_id,
           term_id,
           NULLIF(TRIM(major_cd_4), '')         AS raw_major_code,
           NULLIF(TRIM(college_cd_4), '')       AS raw_college_code,
           NULLIF(TRIM(degree_cd_4), '')        AS raw_degree_code,
           NULLIF(TRIM(concentration_cd_4), '') AS raw_concentration_code
    FROM adb_unionstudentmajorterm
    WHERE NULLIF(TRIM(major_cd_4), '') IS NOT NULL
      AND ((COALESCE(degree_cd, '-99') != COALESCE(degree_cd_4, '-99') OR
            COALESCE(college_cd, '-99') != COALESCE(college_cd_4, '-99') OR
            COALESCE(major_cd, '-99') != COALESCE(major_cd_4, '-99') OR
            COALESCE(concentration_cd, '-99') != COALESCE(concentration_cd_4, '-99'))
        AND (COALESCE(degree_cd_2, '-99') != COALESCE(degree_cd_4, '-99') OR
             COALESCE(college_cd_2, '-99') != COALESCE(college_cd_4, '-99') OR
             COALESCE(major_cd_2, '-99') != COALESCE(major_cd_4, '-99') OR
             COALESCE(concentration_cd_2, '') != COALESCE(concentration_cd_4, ''))
        AND (COALESCE(degree_cd_3, '-99') != COALESCE(degree_cd_4, '-99') OR
             COALESCE(college_cd_3, '-99') != COALESCE(college_cd_4, '-99') OR
             COALESCE(major_cd_3, '-99') != COALESCE(major_cd_4, '-99') OR
             COALESCE(concentration_cd_3, '-99') != COALESCE(concentration_cd_4, '-99')
               )))
  , legacy_student_term_population AS (
        SELECT student.student_id,
                    term.term_id
             FROM (SELECT student_id,
                          StudentProgressTerm.term_id,
                          MIN(TO_DATE(CASE
                                          WHEN <global_ir_include_registered_gdstudentmajorbyterm>
                                          AND lifetime_attempted_credits > 0 THEN start_date END, 'YYYYMMDD'))
                          OVER (PARTITION BY student_id) AS MinTermStartDate
                   FROM adb_unionstudentprogressterm StudentProgressTerm
                            INNER JOIN adb_unionstandardterm StandarTerm
                                       ON StudentProgressTerm.term_id = StandarTerm.term_id
                  ) studentterm
                      INNER JOIN adb_unionstudent student
                                 ON student.student_id = studentterm.student_id
                      INNER JOIN adb_gdterm term
                                 ON studentterm.term_id = term.term_id
                                     AND term.term_start_date >= studentterm.MinTermStartDate
             WHERE studentterm.MinTermStartDate >= (SELECT term_start_date FROM adb_gdterm WHERE term_rank_number = 1)
               AND coalesce(student.student_admit_cd, '') NOT IN (<global_filter_student_admit_cd>)
)
, legacy_NotNullPrimaryMajor AS (
    SELECT  studentXtermXmajor_NOTNULL.student_id,
                    studentXtermXmajor_NOTNULL.term_id,
                    eab_major_cd
    FROM (
             SELECT studentterm.student_id,
                    studentterm.term_id,
                    COALESCE(major.raw_major_code, 'Missing Value')         as raw_major_code,
                    COALESCE(major.raw_college_code, 'Missing Value')       as raw_college_code,
                    COALESCE(major.raw_degree_code, 'Missing Value')        as raw_degree_code,
                    COALESCE(major.raw_concentration_code, 'Missing Value') as raw_concentration_code
             FROM legacy_student_term_population studentterm
                      LEFT JOIN legacy_studentmajors major
                                ON studentterm.student_id = major.student_id
                                    AND studentterm.term_id = major.term_id
         ) studentXtermXmajor_NOTNULL
             JOIN adb_eabmajormaplkp IncludedMajorMap
                  ON studentXtermXmajor_NOTNULL.raw_major_code = IncludedMajorMap.raw_major_cd
                      AND studentXtermXmajor_NOTNULL.raw_college_code =
                          COALESCE(IncludedMajorMap.raw_college_cd, 'Missing Value')
                      AND studentXtermXmajor_NOTNULL.raw_degree_code =
                          COALESCE(IncludedMajorMap.raw_degree_cd, 'Missing Value')
                      AND studentXtermXmajor_NOTNULL.raw_concentration_code =
                          COALESCE(IncludedMajorMap.raw_concentration_cd, 'Missing Value')
                      AND exclude_from_ir_analysis = 'No'
)
, legacy_NullPrimaryMajor AS (
    SELECT studentterm.student_id,
           studentterm.term_id,
           'Missing Value' AS eab_major_cd
    FROM legacy_student_term_population studentterm
             LEFT JOIN adb_unionstudentmajorterm major
                       ON studentterm.student_id = major.student_id
                           AND studentterm.term_id = major.term_id
    WHERE major_cd IS NULL
    AND NOT EXISTS (SELECT student_id, term_id
        FROM legacy_NotNullPrimaryMajor
        WHERE legacy_NotNullPrimaryMajor.student_id = studentterm.student_id
          AND legacy_NotNullPrimaryMajor.term_id = studentterm.term_id)
)
, legacy_studentXtermXmajor AS (
    SELECT DISTINCT student_id, term_id, eab_major_cd FROM legacy_NotNullPrimaryMajor
    UNION ALL
    SELECT DISTINCT student_id, term_id, eab_major_cd FROM legacy_NullPrimaryMajor
)
-- SELECT legacy_studentXtermXmajor.student_id, legacy_studentXtermXmajor.term_id, legacy_studentXtermXmajor.eab_major_cd as major_cd
-- FROM legacy_studentXtermXmajor
--          LEFT JOIN adb_gdstudentmajorbyterm
--                    ON legacy_studentXtermXmajor.student_id = adb_gdstudentmajorbyterm.student_id
--                        AND legacy_studentXtermXmajor.term_id = adb_gdstudentmajorbyterm.term_id
--                        AND legacy_studentXtermXmajor.eab_major_cd = adb_gdstudentmajorbyterm.major_cd
-- WHERE adb_gdstudentmajorbyterm.student_id IS NULL;

-- SELECT adb_gdstudentmajorbyterm.student_id, adb_gdstudentmajorbyterm.term_id, adb_gdstudentmajorbyterm.major_cd
-- FROM adb_gdstudentmajorbyterm
--      LEFT JOIN  legacy_studentXtermXmajor
--                    ON legacy_studentXtermXmajor.student_id = adb_gdstudentmajorbyterm.student_id
--                        AND legacy_studentXtermXmajor.term_id = adb_gdstudentmajorbyterm.term_id
--                        AND legacy_studentXtermXmajor.eab_major_cd = adb_gdstudentmajorbyterm.major_cd
-- WHERE legacy_studentXtermXmajor.student_id IS NULL;
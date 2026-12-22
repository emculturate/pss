-- root_cause: CTE_INSIDE_SUBQUERY
-- path: minos/products/aps/transformations/update_aps_eabprogramlkp_is_active.sql
-- lines: 3-142
-- statement_kind: UPDATE
-- primary: REPORT_ERROR @ 6:9 token=with
-- message: Line 6:9 - unexpected input: 'with' in rule script: with programs as (
-- blocker_chain: CTE_INSIDE_SUBQUERY
-- residual: CTE_INSIDE_SUBQUERY (FAIL)
UPDATE aps_eabprogramlkp
SET is_active = TRUE
FROM (
         with programs as (
             SELECT student_id,
                    term_code       as term_id,
                    campus_code,
                    student_classification_code,
                    level_code      as student_level_code,
                    residency_code,
                    housing_ind,
                    passed_credits,
                    major_code_1,
                    major_code_2,
                    major_code_3,
                    major_code_4,
                    college_code    as college_code_1,
                    college_code_2,
                    college_code_3,
                    college_code_4,
                    department_code as department_code_1,
                    department_code_2,
                    department_code_3,
                    department_code_4,
                    concentration_code_1,
                    concentration_code_2,
                    concentration_code_3,
                    concentration_code_4,
                    degree_code_1,
                    degree_code_2,
                    degree_code_3,
                    degree_code_4,
                    withdrawal_reason,
                    academic_standing_code
             FROM ds_aps_sarstudentterm
             WHERE <global_turn_on_PLA> = 'PLA'
             UNION
             SELECT student_id,
                    term_id,
                    campus_code,
                    student_classification_code,
                    student_level_code,
                    residency_code,
                    housing_ind,
                    passed_credits,
                    major_code_1,
                    major_code_2,
                    major_code_3,
                    major_code_4,
                    college_code    as college_code_1,
                    college_code_2,
                    college_code_3,
                    college_code_4,
                    department_code as department_code_1,
                    department_code_2,
                    department_code_3,
                    department_code_4,
                    concentration_code_1,
                    concentration_code_2,
                    concentration_code_3,
                    concentration_code_4,
                    degree_code_1,
                    degree_code_2,
                    degree_code_3,
                    degree_code_4,
                    withdrawal_reason,
                    academic_standing_code
             FROM ds_aps_instudentprogsandcredit
             WHERE <global_turn_on_PLA> = 'Non PLA')
         SELECT aps_eabacademicyearlkp.term_id
              , college_code
              , campus_code
              , department_code
              , degree_code
              , major_code
              , concentration_code
              , concat(college_code, campus_code, department_code
             , degree_code, major_code, concentration_code) as program_lookup_joinkey
         FROM (
                  SELECT term_id
                       , college_code_1       as college_code
                       , campus_code          as campus_code
                       , department_code_1    as department_code
                       , degree_code_1        as degree_code
                       , major_code_1         as major_code
                       , concentration_code_1 as concentration_code
                  FROM programs
                  WHERE <global_programs_filter>
                  UNION
                  SELECT term_id
                       , college_code_2       as college_code
                       , campus_code          as campus_code
                       , department_code_2    as department_code
                       , degree_code_2        as degree_code
                       , major_code_2         as major_code
                       , concentration_code_2 as concentration_code
                  FROM programs
                  WHERE <global_programs_filter>
                  UNION
                  SELECT term_id
                       , college_code_3       as college_code
                       , campus_code          as campus_code
                       , department_code_3    as department_code
                       , degree_code_3        as degree_code
                       , major_code_3         as major_code
                       , concentration_code_3 as concentration_code
                  FROM programs
                  WHERE <global_programs_filter>
                  UNION
                  SELECT term_id
                       , college_code_4       as college_code
                       , campus_code          as campus_code
                       , department_code_4    as department_code
                       , degree_code_4        as degree_code
                       , major_code_4         as major_code
                       , concentration_code_4 as concentration_code
                  FROM programs
                  WHERE <global_programs_filter>
                  UNION ALL
                  SELECT term_id
                       , 'No Term Record Available' as campus_code
                       , 'No Term Record Available' as college_code
                       , 'No Term Record Available' as department_code
                       , 'No Term Record Available' as degree_code
                       , 'No Term Record Available' as major_code
                       , 'No Term Record Available' as concentration_code
                  FROM ds_aps_instudentcourses
                           LEFT JOIN (SELECT DISTINCT concat(student_id, term_id) as key
                                      FROM programs
                                      WHERE <global_programs_filter>
                  ) ds_aps_sarstudentterm
                                     ON key =
                                        concat(ds_aps_instudentcourses.student_id, ds_aps_instudentcourses.term_id)
                  WHERE key IS NULL
                    AND <global_ds_aps_instudentcourse>) code
                  JOIN aps_eabacademicyearlkp ON aps_eabacademicyearlkp.term_id = code.term_id
         WHERE aps_eabacademicyearlkp.is_active = TRUE) prog
WHERE prog.program_lookup_joinkey = aps_eabprogramlkp.program_lookup_joinkey
  AND (prog.degree_code IS NOT NULL
    OR prog.major_code IS NOT NULL);
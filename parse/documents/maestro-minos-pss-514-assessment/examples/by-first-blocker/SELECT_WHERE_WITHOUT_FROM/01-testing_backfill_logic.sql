-- root_cause: SELECT_WHERE_WITHOUT_FROM
-- path: minos/data_tests/testing_backfill_logic.sql
-- lines: 14-53
-- statement_kind: WITH
-- primary: REPORT_ERROR @ 39:35 token=FROM
-- message: Line 39:35 - unexpected input: 'FROM' in rule script: FROM
-- blocker_chain: SELECT_WHERE_WITHOUT_FROM > OTHER_SYNTAX
-- residual: OTHER_SYNTAX (FAIL)
with first_major_term_per_student AS (SELECT student_id,
                                            major_cd,
                                            term_id,
                                            college_cd,
                                            degree_cd,
                                            concentration_cd,
                                            major_cd_2,
                                            college_cd_2,
                                            degree_cd_2,
                                            concentration_cd_2,
                                            term_row,
                                            major_term_rank
                   FROM (SELECT student_id,
                                          major_cd,
                                          smt.term_id,
                                          college_cd,
                                          degree_cd,
                                          concentration_cd,
                                          major_cd_2,
                                          college_cd_2,
                                          degree_cd_2,
                                          concentration_cd_2,
                                          term_row,
                                          ROW_NUMBER()
                                          OVER (PARTITION BY studeNULL,t
                                   FROM    
                                     standardterm) terms
                                                      ON terms.TERM_ID = smt.TERM_ID
                                   WHERE 'Y' = 'Y') AS first_non_null_major
                                                        WHERE major_term_rank = 1)
select smt.student_id,smt.term_id,smt.major_cd,first_major_term_per_student.major_cd,terms.term_row,
                   first_major_term_per_student.term_row
                   from adb_eabstudentmajorterm smt inner join (SELECT ROW_NUMBER() OVER (ORDER BY start_date) AS term_row, term_id
      FROM adb_standardterm) terms
                       on terms.term_id=smt.term_id
                       left join  first_major_term_per_student
                        on terms.term_row<first_major_term_per_student.term_row
                        and smt.student_id=first_major_term_per_student.student_id
                            --terms.term_id=first_major_term_per_student.term_id
where smt.student_id=<student_id>;
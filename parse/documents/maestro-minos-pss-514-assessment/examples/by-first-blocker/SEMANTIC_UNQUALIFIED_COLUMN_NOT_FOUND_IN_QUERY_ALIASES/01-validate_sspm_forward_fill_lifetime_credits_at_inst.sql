-- root_cause: SEMANTIC:UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES
-- path: minos/data_tests/validate_sspm_forward_fill_lifetime_credits_at_inst.sql
-- lines: 22-48
-- statement_kind: WITH
-- primary: UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES @ 25:17 token=academic_start_dt
-- message: Statement 1 (l:8): Unqualified column 'academic_start_dt' at (l:8 c:17) was not found in output interface of any visible query alias [insert_eabscorefilterstudentinfo].
-- blocker_chain: SEMANTIC:UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES
-- residual: SEMANTIC:UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES (FAIL)
WITH eabscorefilterstudentinfo AS
         (SELECT student_id,
                 term_id,
                 academic_start_dt,
                 lifetime_credits_at_inst,
                 sum(CASE WHEN lifetime_credits_at_inst IS NULL THEN 0 ELSE 1 END)
                 OVER (PARTITION BY student_id ORDER BY academic_start_dt) AS value_partition
          FROM (SELECT DISTINCT ds_campus_studentcoursefd.student_id,
                                ds_campus_studentcoursefd.term_id,
                                academic_start_dt::DATE,
                                lifetime_credits_at_inst
                FROM ds_campus_studentcoursefd
                         INNER JOIN ds_campus_termfd
                                    ON ds_campus_studentcoursefd.term_id = ds_campus_termfd.term_id
                         LEFT JOIN ds_campus_studentacademicrecordfd
                                   ON ds_campus_studentcoursefd.student_id = ds_campus_studentacademicrecordfd.student_id
                                       AND ds_campus_studentcoursefd.term_id = ds_campus_studentacademicrecordfd.term_id
               ) AS insert_eabscorefilterstudentinfo
         )
SELECT term_id,
       academic_start_dt,
       lifetime_credits_at_inst,
       first_value(eabscorefilterstudentinfo.lifetime_credits_at_inst)
       OVER (PARTITION BY eabscorefilterstudentinfo.student_id, value_partition ORDER BY academic_start_dt) AS updated_lifetime_credits_at_inst
FROM eabscorefilterstudentinfo
WHERE eabscorefilterstudentinfo.student_id = '' -- replace with a student_id from above query
ORDER BY 2;
-- root_cause: SEMANTIC:QUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIAS
-- path: minos/data_tests/testing_alerts_cases.sql
-- lines: 303-344
-- statement_kind: WITH
-- primary: QUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIAS @ 327:85 token=term_boundaries.academic_end_dt
-- message: Statement 1 (l:30): Qualified column 'academic_end_dt' at (l:30 c:85) was not found in output interface of query alias 'term_boundaries'.
-- blocker_chain: SEMANTIC:QUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIAS
-- residual: SEMANTIC:QUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIAS (FAIL)
WITH alerts AS (
     SELECT
					  alerts.issued_for_id::TEXT AS issued_for_id
					, term_id
					, alerts.campus_id                                            AS alert_id
				  FROM ds_campus_alertsgf AS alerts
					  LEFT JOIN
				  /* get boundary_start_date and academic_end_dt for student's enrolled terms only */
					  (
						  SELECT
							  student_by_term.campus_student_user_id
							, student_by_term.term_id
							  /* For each student, take the day after the previous term ended as the start date as the lower boundary  */
							, COALESCE(LAG(term_lkp.academic_end_dt::DATE)
							  OVER (PARTITION BY campus_student_user_id ORDER BY term_lkp.academic_start_dt::DATE) +
							  1, academic_start_dt::DATE) AS boundary_start_date
							, term_lkp.academic_end_dt::DATE
						  FROM ds_campus_gdstudentsbyterm AS student_by_term
							  INNER JOIN ds_campus_gdterm AS term_lkp
										 USING (term_id)
					  )
										  AS term_boundaries /* this subquery creates a lookup of date ranges where the start date is after the end of the previous term. */
				  ON alerts.issued_for_id::TEXT = term_boundaries.campus_student_user_id
					  AND
					 alerts.source_created_at::DATE BETWEEN term_boundaries.boundary_start_date AND term_boundaries.academic_end_dt
)
SELECT student_hash_id, term_id, alert_id
FROM ds_campus_gdstudentbytermalertcase
WHERE case_id IS NULL
  AND concat(student_hash_id, term_id, alert_id) IN
      (SELECT concat(ds_campus_gdstudentsbyterm.student_hash_id, alerts.term_id, alerts.alert_id)
       FROM ds_campus_gdstudentsbyterm
                JOIN alerts
                     ON ds_campus_gdstudentsbyterm.campus_student_user_id =
                        alerts.issued_for_id
                         AND ds_campus_gdstudentsbyterm.term_id = alerts.term_id
                JOIN ds_campus_gdstudents
                     ON ds_campus_gdstudentsbyterm.student_hash_id =
                        ds_campus_gdstudents.student_hash_id
                JOIN ds_campus_gdterm
                     ON ds_campus_gdstudentsbyterm.term_id
                         = ds_campus_gdterm.term_id);
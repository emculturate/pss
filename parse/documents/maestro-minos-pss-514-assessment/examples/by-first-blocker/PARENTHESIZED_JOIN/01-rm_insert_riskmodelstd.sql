-- root_cause: PARENTHESIZED_JOIN
-- path: minos/products/campus/transformations/rm_insert_riskmodelstd.sql
-- lines: 1-65
-- statement_kind: INSERT
-- primary: REPORT_ERROR @ 49:14 token=adb_riskmodelstdprogressterm
-- message: Line 49:14 - unexpected input: 'adb_riskmodelstdprogressterm' in rule script: FROM ((adb_riskmodelstdprogressterm spt
-- blocker_chain: PARENTHESIZED_JOIN > OTHER_SYNTAX
-- residual: OTHER_SYNTAX (FAIL)
INSERT INTO adb_riskmodelstd
(student_id, ever_graduated, registered_years, first_term_start_date,
 first_academic_year, last_term_start_date, last_academic_year, first_year_end_date,
 first_term_transfer_credits, raw_first_enrolled_term, admission_postal_code,
 high_school_gpa, transfer_student, international, ethnicity, gender, high_school_percentile,
 high_school_size, high_school_state, date_of_birth, first_generation, legacy_student, veteran,
 readmitted, marital_status, student_age_at_first_term, student_admit_cd)
SELECT agg_table.student_id,
       agg_table.ever_graduated,
       agg_table.registered_years,
       agg_table.first_term_start_date,
       agg_table.first_academic_year,
       agg_table.last_term_start_date,
       agg_table.last_academic_year,
       agg_table.first_year_end_date,
       agg_table.first_term_transfer_credits,
       adb_unionstudent.first_enrolled_term,
       adb_unionstudent.admission_postal_code,
       adb_unionstudent.high_school_gpa::double precision,
       adb_unionstudent.transfer_student,
       adb_unionstudent.international,
       adb_unionstudent.ethnicity,
       adb_unionstudent.gender,
       adb_unionstudent.high_school_percentile::double precision,
       adb_unionstudent.high_school_size::numeric::integer,
       adb_unionstudent.high_school_state,
       adb_unionstudent.date_of_birth::date,
       adb_unionstudent.first_generation,
       adb_unionstudent.legacy_student,
       adb_unionstudent.veteran_ind,
       adb_unionstudent.readmitted,
       adb_unionstudent.marital_status,
       date_part('year'::text, age((agg_table.first_term_start_date)::timestamp with time zone,
                                   (adb_unionstudent.date_of_birth)::timestamp with time zone)) AS student_age_at_first_term,
       adb_unionstudent.student_admit_cd
FROM ((SELECT spt.student_id,
              CASE
                  WHEN bool_or(((sge.graduation_ind)::text = 'Y'::text)) THEN 1
                  ELSE 0
                  END                                                                                 AS ever_graduated,
              (((max(st.end_date) - min(st.start_date)))::double precision /
               (365)::double precision)                                                               AS registered_years,
              min(st.start_date)                                                                      AS first_term_start_date,
              min(st.academic_year)                                                                   AS first_academic_year,
              max(st.start_date)                                                                      AS last_term_start_date,
              max(st.academic_year)                                                                   AS last_academic_year,
              (min(st.start_date) + '1 year'::interval)                                               AS first_year_end_date,
              min(spt.lifetime_transfer_credits)                                                      AS first_term_transfer_credits
       FROM ((adb_riskmodelstdprogressterm spt
           INNER JOIN adb_riskmodelstdcoursetermtmp sct USING (student_id, term_id)
           INNER JOIN (SELECT DISTINCT student_id, term_id
                       FROM adb_riskmodelstdmajortermtemp) Majors
USING (student_id, term_id)
           JOIN adb_riskmodelterm st USING (term_id))
                LEFT JOIN (SELECT DISTINCT adb_riskmodelstdgrad.student_id,
                                           adb_riskmodelstdgrad.graduation_ind
                           FROM adb_riskmodelstdgrad
                           WHERE ((adb_riskmodelstdgrad.graduation_ind)::text = 'Y'::text)) sge USING (student_id))
       WHERE (spt.lifetime_transfer_credits IS NULL
           OR spt.lifetime_transfer_credits = 0
           OR (spt.lifetime_credits_at_inst IS NOT NULL AND spt.lifetime_credits_at_inst > 0)
           OR (spt.lifetime_attempted_credits IS NOT NULL AND spt.lifetime_attempted_credits > 0))
       GROUP BY spt.student_id) agg_table
    INNER JOIN adb_unionstudent USING (student_id))
    INNER JOIN adb_riskmodelstdinanalysis USING (student_id);
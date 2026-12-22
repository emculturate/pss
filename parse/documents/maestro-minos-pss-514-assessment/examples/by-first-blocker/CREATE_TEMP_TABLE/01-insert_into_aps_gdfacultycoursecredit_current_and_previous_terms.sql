-- root_cause: CREATE_TEMP_TABLE
-- path: minos/products/aps/transformations/insert_into_aps_gdfacultycoursecredit_current_and_previous_terms.sql
-- lines: 2-84
-- statement_kind: CREATE
-- primary: REPORT_ERROR @ 2:7 token=TEMPORARY
-- message: Line 2:7 - unexpected input: 'TEMPORARY' in rule script: CREATE TEMPORARY TABLE aps_gdfacultycoursecredit_temp(term_id,
-- blocker_chain: CREATE_TEMP_TABLE
-- residual:  (PASS)
CREATE TEMPORARY TABLE aps_gdfacultycoursecredit_temp(term_id,
                                                      course_code,
                                                      course_ref_no,
                                                      course_type_desc,
                                                      course_name,
                                                      academic_year_date,
                                                      instructional_method,
                                                      instructor_name,
                                                      subject,
                                                      percent_response,
                                                      maximum_enrollment,
                                                      enrollment_census,
                                                      credit_hours,
                                                      college_code,
                                                      campus_code,
                                                      department_code,
                                                      staff_id,
                                                      course_type_code,
                                                      crosslisted_group_id,
                                                      eab_academic_year,
                                                      eab_term,
                                                      term_start_date,
                                                      term_end_date,
                                                      custom_academic_year_date,
                                                      online_ind,
                                                      section_attribute
    ) AS
SELECT DISTINCT COALESCE(ds_aps_infacultycoursecredit.term_id,
                         aps_gdstudentcourse.term_id)            as term_id
              , COALESCE(ds_aps_infacultycoursecredit.course_code,
                         aps_gdstudentcourse.course_code)        as course_code
              , COALESCE(ds_aps_infacultycoursecredit.course_ref_no,
                         aps_gdstudentcourse.course_ref_no)      as course_ref_no
              , course_type_desc
              , COALESCE(course_name, 'Missing Value')           as course_name
              , aps_academicyearlkp.academic_year_date
              , COALESCE(ds_aps_infacultycoursecredit.instructional_method,
                         aps_gdstudentcourse.instruction_method) as instructional_method
              , COALESCE(NULLIF((CONCAT(first_name, ' ', last_name)), ' '), ds_aps_infacultycoursecredit.staff_id,
                         'Missing Value')                        as instructor_name
              , subject
              , percent_response
              , maximum_enrollment
              , enrollment_census
              , credit_hours
              , COALESCE(ds_aps_infacultycoursecredit.college_code,
                         aps_gdstudentcourse.college_code)       as college_code
              , COALESCE(ds_aps_infacultycoursecredit.campus_code,
                         aps_gdstudentcourse.campus_code)        as campus_code
              , COALESCE(ds_aps_infacultycoursecredit.department_code,
                         aps_gdstudentcourse.department_code)    as department_code
              , COALESCE(staff_id, 'dummy')                      as staff_id
              , COALESCE(ds_aps_infacultycoursecredit.course_type_code,
                         aps_gdstudentcourse.course_type_code)   as course_type_code
              , crosslisted_group_id
              , aps_academicyearlkp.eab_academic_year
              , aps_academicyearlkp.eab_term
              , aps_academicyearlkp.term_start_date
              , aps_academicyearlkp.term_end_date
              , aps_academicyearlkp.custom_academic_year_date
              , ds_aps_infacultycoursecredit.online_ind
              , COALESCE(ds_aps_infacultycoursecredit.section_attribute,
                         aps_gdstudentcourse.section_attribute)  as section_attribute
FROM ds_aps_infacultycoursecredit
         LEFT JOIN aps_gdstudentcourse
                   ON CONCAT_WS('|', ds_aps_infacultycoursecredit.term_id,
                                ds_aps_infacultycoursecredit.course_code,
                                ds_aps_infacultycoursecredit.course_ref_no) = coursekey
                       AND eab_registered_ind = 'Yes'
         JOIN (SELECT term_id
                    , eab_academic_year
                    , eab_term
                    , term_start_date
                    , term_end_date
                    , academic_year_date
                    , custom_academic_year_date
               FROM aps_gdterm
               WHERE future_term_indicator IN ('Previous', 'Current')) aps_academicyearlkp
              ON COALESCE(ds_aps_infacultycoursecredit.term_id, aps_gdstudentcourse.term_id) =
                 aps_academicyearlkp.term_id
WHERE (enrollment_census > 0 OR aps_gdstudentcourse.coursekey IS NOT NULL)
  AND <global_ds_aps_infacultycoursecredit>
  AND <custom_insert_into_aps_gdfacultycoursecredit_current_and_previous_terms> = 'false';
-- root_cause: STRING_LITERAL_BACKSLASH
-- path: minos/products/aps/transformations/insert_into_aps_eabcourselkp.sql
-- lines: 5-94
-- statement_kind: INSERT
-- primary: REPORT_ERROR @ 33:70 token='
-- message: Line 31:70 - unexpected input: ''' in rule script: then SUBSTRING(course_code, '([A-Z&\s]{2,10})')
-- blocker_chain: STRING_LITERAL_BACKSLASH > SUBSTRING_FROM
-- residual:  (PASS_WITH_FINDINGS)
INSERT
INTO aps_eabcourselkp
( college_code
, campus_code
, department_code
, course_code
, course_prefix
, course_type_code
, section_attribute
, online_ind
, course_level
, instructional_method
, course_lookup_joinkey
, eab_college_name
, eab_campus_name
, eab_department_name
, eab_course_level
, eab_course_type
, eab_instructional_mode
, eab_course_division
, is_active)
SELECT DISTINCT college_code
              , campus_code
              , department_code
              , course_code
              , CONCAT(split_part(course_code,
                                  case
                                      when SUBSTRING(course_code, '([A-Z&]{3,10})') is null
                                          then SUBSTRING(course_code, '([A-Z&\s]{2,10})')
                                      else SUBSTRING(course_code, '([A-Z&\s]{3,10})') end, 1),
                       case
                           when SUBSTRING(course_code, '([A-Z&]{2,10})') is null
                               then SUBSTRING(course_code, '([A-Z&\s]{1,10})')
                           else SUBSTRING(course_code, '([A-Z&\s]{2,10})') end)   as course_prefix
              , course_type_code
              , section_attribute
              , online_ind
              , course_level
              , instructional_method
              , concat(campus_code, college_code, department_code, course_code, course_type_code,
                       section_attribute, online_ind, instructional_method)
              , COALESCE(NULLIF(trim(college_code), ''), 'Missing Value')         as eab_college_name
              , COALESCE(NULLIF(trim(campus_code), ''), 'Missing Value')          as eab_campus_name
              , COALESCE(NULLIF(trim(department_code), ''), 'Missing Value')      as eab_department_name
              , COALESCE(NULLIF(trim(course_level), ''), 'Missing Value')         as eab_course_level
              , COALESCE(NULLIF(trim(course_type_code), ''), 'Missing Value')     as eab_course_type
              , COALESCE(NULLIF(trim(instructional_method), ''), 'Missing Value') as eab_instructional_mode
              , CASE
                    WHEN SUBSTRING(course_code FROM '[0-9]') IN ('0') THEN 'Developmental'
                    WHEN SUBSTRING(course_code FROM '[0-9]') IN ('1', '2') THEN 'Lower Division'
                    WHEN SUBSTRING(course_code FROM '[0-9]') IN ('3', '4') THEN 'Upper Division'
                    WHEN SUBSTRING(course_code FROM '[0-9]') IN ('5', '6') THEN 'Graduate'
                    WHEN SUBSTRING(course_code FROM '[0-9]') IN ('7', '8', '9') THEN 'Doctoral'
                    ELSE 'Other' END                                              as eab_course_division
              , false
FROM (
-- course subquery identifies all codes that are present in ds_aps_infaculttycoursecredit and ds_aps_instudentcourses.
         SELECT DISTINCT
                         COALESCE(ds_aps_infacultycoursecredit.college_code,
                         ds_aps_instudentcourses.college_code)       as college_code
              , COALESCE(ds_aps_infacultycoursecredit.campus_code,
                         ds_aps_instudentcourses.campus_code)        as campus_code
              , COALESCE(ds_aps_infacultycoursecredit.department_code,
                         ds_aps_instudentcourses.department_code)    as department_code
              , COALESCE(ds_aps_infacultycoursecredit.course_code,
                         ds_aps_instudentcourses.course_code) as course_code
              , COALESCE(ds_aps_infacultycoursecredit.course_type_code,
                         ds_aps_instudentcourses.course_type_code)   as course_type_code
              , COALESCE(ds_aps_infacultycoursecredit.section_attribute,
                         ds_aps_instudentcourses.section_attribute)  as section_attribute
              , COALESCE(ds_aps_infacultycoursecredit.instructional_method,
                         ds_aps_instudentcourses.instruction_method) as instructional_method
              , online_ind
              , course_level
         FROM ds_aps_infacultycoursecredit
                  FULL JOIN ds_aps_instudentcourses
                            ON ds_aps_instudentcourses.course_code = ds_aps_infacultycoursecredit.course_code
                                AND ds_aps_instudentcourses.course_ref_no = ds_aps_infacultycoursecredit.course_ref_no
                                AND ds_aps_instudentcourses.term_id = ds_aps_infacultycoursecredit.term_id
        UNION ALL
         SELECT DISTINCT ds_aps_infacultycoursecredit.college_code
                       , ds_aps_infacultycoursecredit.campus_code
                       , ds_aps_infacultycoursecredit.department_code
                       , ds_aps_infacultycoursecredit.course_code
                       , ds_aps_infacultycoursecredit.course_type_code
                       , ds_aps_infacultycoursecredit.section_attribute
                       , ds_aps_infacultycoursecredit.instructional_method
                       , online_ind
                       , course_level
         FROM ds_aps_infacultycoursecredit) course;
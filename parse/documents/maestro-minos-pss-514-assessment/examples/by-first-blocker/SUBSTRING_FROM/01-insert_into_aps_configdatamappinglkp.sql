-- root_cause: SUBSTRING_FROM
-- path: minos/products/aps/transformations/insert_into_aps_configdatamappinglkp.sql
-- lines: 3-303
-- statement_kind: INSERT
-- primary: REPORT_ERROR @ 111:45 token=FROM
-- message: Line 111:45 - unexpected input: 'FROM' in rule script: WHEN SUBSTRING(course_code FROM '[0-9]') IN ('0') THEN 'Developmental'
-- blocker_chain: SUBSTRING_FROM
-- residual:  (PASS_WITH_FINDINGS)
INSERT INTO aps_configdatamappinglkp
            (  data_mapping_key
             , codetype
             , code
             , member_description
             , eab_description)
SELECT DISTINCT  concat('CAMPUS_CODES',campuslkp.campus_code,coalesce(trim(ds_aps_instudentlkp.description)
    ,'Missing Value'),eab_campus_name)
               , 'CAMPUS_CODES'
               , NULLIF(campuslkp.campus_code, '') AS code
               , coalesce(trim(ds_aps_instudentlkp.description),'Missing Value')
               , campuslkp.eab_campus_name
FROM (SELECT campus_code, eab_campus_name
      FROM aps_eabcourselkp
        WHERE aps_eabcourselkp.is_active = TRUE
      UNION
      SELECT campus_code, eab_prog_campus_name AS eab_campus_name
      FROM aps_eabprogramlkp
        WHERE aps_eabprogramlkp.is_active = TRUE) AS campuslkp
LEFT JOIN ds_aps_instudentlkp
ON campuslkp.campus_code=ds_aps_instudentlkp.code
AND ds_aps_instudentlkp.codetype='CAMPUS_CODES'
WHERE trim(campuslkp.campus_code)<>''

UNION ALL

SELECT DISTINCT  concat('COLLEGE_CODES',collegelkp.college_code,coalesce(trim(ds_aps_instudentlkp.description)
    ,'Missing Value'),eab_college_name) AS data_mapping_key
               , 'COLLEGE_CODES' AS codetype
               , NULLIF(collegelkp.college_code, '') AS code
               , coalesce(trim(ds_aps_instudentlkp.description),'Missing Value') AS member_description
               , collegelkp.eab_college_name AS eab_description
FROM (SELECT college_code, eab_college_name
      FROM aps_eabcourselkp
        WHERE aps_eabcourselkp.is_active = TRUE
      UNION
      SELECT college_code, eab_prog_college_name AS eab_college_name
      FROM aps_eabprogramlkp
         WHERE aps_eabprogramlkp.is_active = TRUE) AS collegelkp
LEFT JOIN ds_aps_instudentlkp
ON collegelkp.college_code=ds_aps_instudentlkp.code
AND ds_aps_instudentlkp.codetype='COLLEGE_CODES'
WHERE trim(collegelkp.college_code)<>''

UNION ALL

SELECT DISTINCT  concat('DEPARTMENT_CODES',departmentlkp.department_code,coalesce(trim(ds_aps_instudentlkp.description)
    ,'Missing Value'),eab_department_name) AS data_mapping_key
               , 'DEPARTMENT_CODES' AS codetype
               , NULLIF(departmentlkp.department_code,'') AS code
               , coalesce(trim(ds_aps_instudentlkp.description),'Missing Value') AS member_description
               , eab_department_name AS eab_description
FROM (SELECT department_code , eab_department_name
      FROM aps_eabcourselkp
        WHERE aps_eabcourselkp.is_active = TRUE
      UNION
      SELECT department_code, eab_prog_department_name AS eab_department_name
      FROM aps_eabprogramlkp
      WHERE aps_eabprogramlkp.is_active = TRUE) AS departmentlkp
LEFT JOIN ds_aps_instudentlkp
ON departmentlkp.department_code=ds_aps_instudentlkp.code
AND ds_aps_instudentlkp.codetype='DEPARTMENT_CODES'

UNION ALL

SELECT DISTINCT concat('DEGREE_CODES', degree_code, coalesce(trim(ds_aps_instudentlkp.description)
    , 'Missing Value'), eab_degree_name)                                       AS data_mapping_key
              , 'DEGREE_CODES'                                            AS codetype
              , NULLIF(aps_eabprogramlkp.degree_code, '')                 AS code
              , coalesce(trim(ds_aps_instudentlkp.description), 'Missing Value') AS member_description
              , aps_eabprogramlkp.eab_degree_name                              AS eab_description
FROM aps_eabprogramlkp
         LEFT JOIN ds_aps_instudentlkp
                   ON aps_eabprogramlkp.degree_code = ds_aps_instudentlkp.code
                       AND ds_aps_instudentlkp.codetype = 'DEGREE_CODES'
WHERE aps_eabprogramlkp.is_active = TRUE

UNION ALL

SELECT DISTINCT concat('MAJOR_CODES', major_code, coalesce(trim(ds_aps_instudentlkp.description)
    , 'Missing Value'), eab_major_name)                                       AS data_mapping_key
              , 'MAJOR_CODES'                                            AS codetype
              , NULLIF(aps_eabprogramlkp.major_code, '')                 AS code
              , coalesce(trim(ds_aps_instudentlkp.description), 'Missing Value') AS member_description
              , aps_eabprogramlkp.eab_major_name                              AS eab_description
FROM aps_eabprogramlkp
         LEFT JOIN ds_aps_instudentlkp
                   ON aps_eabprogramlkp.major_code = ds_aps_instudentlkp.code
                       AND ds_aps_instudentlkp.codetype = 'MAJOR_CODES'
WHERE aps_eabprogramlkp.is_active = TRUE

UNION ALL

SELECT DISTINCT  concat('COURSE_TYPE_CODES',aps_eabcourselkp.course_type_code,coalesce(trim(ds_aps_instudentlkp.description)
    ,'Missing Value'),eab_course_type) AS data_mapping_key
               , 'COURSE_TYPE_CODES' AS codetype
               ,  NULLIF(aps_eabcourselkp.course_type_code, '') AS code
               ,  coalesce(trim(ds_aps_instudentlkp.description),'Missing Value') AS member_description
               ,  aps_eabcourselkp.eab_course_type AS eab_description
FROM aps_eabcourselkp
LEFT JOIN ds_aps_instudentlkp
ON aps_eabcourselkp.course_type_code=ds_aps_instudentlkp.code
AND ds_aps_instudentlkp.codetype='COURSE_TYPE_CODES'
WHERE aps_eabcourselkp.is_active = TRUE

UNION ALL

SELECT DISTINCT  concat('COURSE_DIVISION_CODES',course_level,CASE
                  WHEN SUBSTRING(course_code FROM '[0-9]') IN ('0') THEN 'Developmental'
                  WHEN SUBSTRING(course_code FROM '[0-9]') IN ('1', '2') THEN 'Lower Division'
                  WHEN SUBSTRING(course_code FROM '[0-9]') IN ('3', '4') THEN 'Upper Division'
                  WHEN SUBSTRING(course_code FROM '[0-9]') IN ('5', '6') THEN 'Graduate'
                  WHEN SUBSTRING(course_code FROM '[0-9]') IN ('7', '8', '9') THEN 'Doctoral'
                  ELSE 'Other'
                  END, eab_course_division) AS data_mapping_key
               , 'COURSE_DIVISION_CODES' AS codetype
               ,  NULLIF(course_level, '') AS code
               ,  CASE
                  WHEN SUBSTRING(course_code FROM '[0-9]') IN ('0') THEN 'Developmental'
                  WHEN SUBSTRING(course_code FROM '[0-9]') IN ('1', '2') THEN 'Lower Division'
                  WHEN SUBSTRING(course_code FROM '[0-9]') IN ('3', '4') THEN 'Upper Division'
                  WHEN SUBSTRING(course_code FROM '[0-9]') IN ('5', '6') THEN 'Graduate'
                  WHEN SUBSTRING(course_code FROM '[0-9]') IN ('7', '8', '9') THEN 'Doctoral'
                  ELSE 'Other'
                  END AS member_description
               ,  eab_course_division AS eab_description
FROM aps_eabcourselkp
WHERE aps_eabcourselkp.is_active = TRUE

UNION ALL

SELECT DISTINCT concat('INSTRUCTION_METHOD_CODES', instructional_method, coalesce(trim(ds_aps_instudentlkp.description)
    , 'Missing Value'), eab_instructional_mode)                                       AS data_mapping_key
              , 'INSTRUCTION_METHOD_CODES'                                            AS codetype
              , NULLIF(aps_eabcourselkp.instructional_method, '')                 AS code
              , coalesce(trim(ds_aps_instudentlkp.description), 'Missing Value') AS member_description
              , aps_eabcourselkp.eab_instructional_mode                              AS eab_description
FROM aps_eabcourselkp
         LEFT JOIN ds_aps_instudentlkp
                   ON aps_eabcourselkp.instructional_method = ds_aps_instudentlkp.code
                       AND ds_aps_instudentlkp.codetype = 'INSTRUCTION_METHOD_CODES'
WHERE aps_eabcourselkp.is_active = TRUE

UNION ALL

SELECT DISTINCT  concat('STUDENT_CLASSIFICATION_CODES',student_classification_code,
    coalesce(trim(ds_aps_instudentlkp.description),'Missing Value'),eab_student_classification) AS data_mapping_key
               , 'STUDENT_CLASSIFICATION_CODES' AS codetype
               ,  NULLIF(aps_eabstudentlkp.student_classification_code, '') AS code
               ,  coalesce(trim(ds_aps_instudentlkp.description),'Missing Value') AS member_description
               ,  aps_eabstudentlkp.eab_student_classification AS eab_description
FROM aps_eabstudentlkp
LEFT JOIN ds_aps_instudentlkp
ON aps_eabstudentlkp.student_classification_code=ds_aps_instudentlkp.code
AND ds_aps_instudentlkp.codetype='CLASS_CODES'
WHERE aps_eabstudentlkp.is_active = TRUE

UNION ALL

SELECT DISTINCT  concat('STUDENT_LEVEL_CODES',student_level_code,coalesce(trim(ds_aps_instudentlkp.description)
    ,'Missing Value'),eab_student_level) AS data_mapping_key
               , 'STUDENT_LEVEL_CODES' AS codetype
               ,  NULLIF(aps_eabstudentlkp.student_level_code, '')  AS code
               ,  coalesce(trim(ds_aps_instudentlkp.description),'Missing Value') AS member_description
               ,  aps_eabstudentlkp.eab_student_level AS eab_description
FROM aps_eabstudentlkp
LEFT JOIN ds_aps_instudentlkp
ON aps_eabstudentlkp.student_level_code=ds_aps_instudentlkp.code
AND ds_aps_instudentlkp.codetype='LEVEL_CODES'
WHERE aps_eabstudentlkp.is_active = TRUE

UNION ALL

SELECT DISTINCT  concat('REGISTRATION_STATUS_CODES',registration_status_code,coalesce(registration_description
    ,'Missing Value'),eab_registered_ind) AS data_mapping_key
               , 'REGISTRATION_STATUS_CODES' AS codetype
               , NULLIF(registration_status_code, '') AS code
               , coalesce(registration_description,'Missing Value') AS member_description
               , eab_registered_ind AS eab_description
FROM aps_eabcourseregistrationlkp
WHERE aps_eabcourseregistrationlkp.is_active = TRUE

UNION ALL

SELECT DISTINCT  concat('EMPLOYEE_CLASS',employee_class,coalesce(employee_class,'Missing Value')
    ,eab_employee_class) AS data_mapping_key
               , 'EMPLOYEE_CLASS' AS codetype
               ,  NULLIF(employee_class, '') AS code
               ,  coalesce(employee_class,'Missing Value') AS member_description
               ,  eab_employee_class AS eab_description
FROM aps_eabinstructorlkp
WHERE aps_eabinstructorlkp.is_active = TRUE

UNION ALL

SELECT DISTINCT  concat('PEAFACT_RANK_CODE',aps_eabinstructorlkp.peafact_rank_code,coalesce(trim(employee.peafact_rank_desc)
    ,'Missing Value'),eab_peafact_rank) AS data_mapping_key
               , 'PEAFACT_RANK_CODE' AS codetype
               ,  NULLIF(aps_eabinstructorlkp.peafact_rank_code, '') AS code
               ,  coalesce(trim(employee.peafact_rank_desc),'Missing Value') AS member_description
               ,  eab_peafact_rank AS eab_description
FROM aps_eabinstructorlkp
LEFT JOIN (SELECT DISTINCT peafact_rank_code, peafact_rank_desc from ds_aps_inemployee) employee
ON employee.peafact_rank_code = aps_eabinstructorlkp.peafact_rank_code
WHERE aps_eabinstructorlkp.is_active = TRUE

UNION ALL

SELECT DISTINCT  concat('TENURE_CODE',tenure_code,coalesce(tenure_status,'Missing Value')
    ,eab_tenure_type) AS data_mapping_key
               , 'TENURE_CODE' AS codetype
               ,  NULLIF(tenure_code, '') AS code
               ,  coalesce(tenure_status,'Missing Value') AS member_description
               ,  eab_tenure_type AS eab_description
FROM aps_eabinstructorlkp
WHERE aps_eabinstructorlkp.is_active = TRUE

UNION ALL

SELECT DISTINCT  concat('IFTE',eab_term,coalesce(default_full_instr_load::varchar,'Missing Value')
    ,coalesce(eab_full_instr_load::varchar,'Missing Value')) AS data_mapping_key
               , 'IFTE' AS codetype
               , eab_term AS code
               , coalesce(default_full_instr_load::varchar,'Missing Value') AS member_description
               , coalesce(eab_full_instr_load::varchar,'Missing Value') AS eab_description
FROM aps_eabacademicyearlkp
WHERE aps_eabacademicyearlkp.is_active = TRUE

UNION ALL

SELECT DISTINCT  concat('DFW_IND',dfw_ind,final_grade) AS data_mapping_key
               , 'DFW_IND' AS codetype
               ,  NULLIF(final_grade, '') AS code
               ,  CASE WHEN final_grade LIKE ('D%') THEN 'TRUE'
                  WHEN final_grade LIKE ('F%') THEN 'TRUE'
                  WHEN final_grade LIKE ('W%') THEN 'TRUE'
                  ELSE 'FALSE'
                  END AS member_description
               ,  dfw_ind AS eab_description
FROM aps_eabgradelkp
WHERE aps_eabgradelkp.is_active = TRUE

UNION ALL

SELECT concat('SORT_ORDER', sort_order_label, value, sort_order)
     , 'SORT_ORDER' as codetype
     , 'EAB_TERM'                        as code
     , value
     , sort_order::varchar
FROM aps_eabsortorderlkp
WHERE sort_order_label = 'eab_term'

UNION ALL

SELECT concat('SORT_ORDER', sort_order_label, value, sort_order)
     , 'SORT_ORDER' as codetype
     , 'EAB_STUDENT_LEVEL'                        as code
     , value
     , sort_order::varchar
FROM aps_eabsortorderlkp
WHERE sort_order_label = 'eab_student_level'

UNION ALL

SELECT concat('SORT_ORDER', sort_order_label, value, sort_order)
     , 'SORT_ORDER' as codetype
     , 'EAB_STUDENT_CLASSIFICATION'                        as code
     , value
     , sort_order::varchar
FROM aps_eabsortorderlkp
WHERE sort_order_label = 'eab_student_classification'

UNION ALL

SELECT concat('SORT_ORDER', sort_order_label, value, sort_order)
     , 'SORT_ORDER' as codetype
     , 'EAB_COURSE_DIVISION'                        as code
     , value
     , sort_order::varchar
FROM aps_eabsortorderlkp
WHERE sort_order_label = 'eab_course_division'

UNION ALL

SELECT concat('SORT_ORDER', sort_order_label, value, sort_order)
     , 'SORT_ORDER' as codetype
     , 'EAB_INSTRUCTOR_RANK'                        as code
     , value
     , sort_order::varchar
FROM aps_eabsortorderlkp
WHERE sort_order_label = 'eab_peafact_rank'

UNION ALL

SELECT concat('SORT_ORDER', sort_order_label, value, sort_order)
     , 'SORT_ORDER' as codetype
     , 'EAB_INSTRUCTOR_TYPE'                        as code
     , value
     , sort_order::varchar
FROM aps_eabsortorderlkp
WHERE sort_order_label = 'eab_tenure_type';
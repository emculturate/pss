-- root_cause: AGGREGATE_DISTINCT
-- path: minos/products/aps/transformations/insert_into_aps_gdcourse.sql
-- lines: 4-62
-- statement_kind: INSERT
-- primary: REPORT_ERROR @ 56:22 token=DISTINCT
-- message: Line 55:22 - unexpected input: 'DISTINCT' in rule script: string_agg(DISTINCT course_code::text, '/') crosslist_course_codes
-- blocker_chain: AGGREGATE_DISTINCT > POSTFIX_NOTNULL
-- residual:  (PASS_WITH_FINDINGS)
INSERT INTO aps_gdcourse
( coursekey
, course_pk
, term_id
, course_ref_no
, course_type_code
, course_type_desc
, eab_course_type
, eab_course_division
, course_name
, course_code
, instructional_method
, eab_instructional_mode
, eab_course_level
, course_prefix
, eab_master_course_ind
, eab_section_combined_ind
, crosslisted_group_id
, calculated_crosslisted_group_id
, master_course_key
, crosslist_course_codes
, section_day_time
, course_code_course_name)
SELECT DISTINCT coursekey
              , CONCAT_WS('|', fcc.term_id, fcc.course_code,
                          fcc.course_ref_no,
                          fcc.section_attribute
              , fcc.instructional_method, fcc.course_type_code)                 as course_pk
              , fcc.term_id
              , fcc.course_ref_no
              , course_type_code
              , course_type_desc
              , eab_course_type
              , eab_course_division                                   AS course_division
              , COALESCE(course_name, 'Missing Value')                as course_name
              , fcc.course_code
              , instructional_method
              , eab_instructional_mode
              , eab_course_level                                      AS eab_course_level
              , course_prefix                                         AS eab_course_prefix
              , COALESCE(eab_master_course_ind, 'No')                 AS eab_master_course_ind
              , eab_section_combined_ind
              , COALESCE(crosslisted_group_id, '')
              , COALESCE(calculated_crosslisted_group_id, '')
              , master_course_key
              , COALESCE(grp.crosslist_course_codes, fcc.course_code) AS crosslist_course_codes
              , 'Missing Value'
              , CONCAT_WS(' - ', fcc.course_code, course_name)
FROM aps_gdfacultycoursecredit fcc
         LEFT JOIN (
    SELECT eab_crosslisted_group_id,
           master_course_key,
           string_agg(DISTINCT course_code::text, '/') crosslist_course_codes
    FROM aps_gdfacultycoursecredit
    WHERE eab_crosslisted_group_id <> ''
      AND eab_crosslisted_group_id NOTNULL
    GROUP BY 1, 2
) grp USING (eab_crosslisted_group_id, master_course_key)
WHERE <custom_insert_into_aps_gdcourse> = 'false';
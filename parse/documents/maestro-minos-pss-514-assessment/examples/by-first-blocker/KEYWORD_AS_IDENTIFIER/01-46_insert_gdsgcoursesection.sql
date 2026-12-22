-- root_cause: KEYWORD_AS_IDENTIFIER
-- path: minos/products/campus/transformations/46_insert_gdsgcoursesection.sql
-- lines: 3-51
-- statement_kind: INSERT
-- primary: REPORT_ERROR @ 17:6 token=hour
-- message: Line 17:6 - unexpected input: 'hour' in rule script: , hour
-- blocker_chain: KEYWORD_AS_IDENTIFIER
-- residual:  (PASS_WITH_FINDINGS)
INSERT into ds_campus_gdsgcoursesection
    (created_at
    , updated_at
    , coursesection_key
    , course_id
    , course_name
    , section_id
    , term_id
    , seats_offered
    , make_date_day_of_week
    , from_tm
    , to_tm
    , course_number
    , greendale_term_id
    , hour
    , instructor
    , section_cd)

SELECT now()
     , now()
     , concat(section.nk,sectiontime.nk,generate_series(extract(HOUR FROM coalesce(from_tm,'00:00'))::integer, extract(HOUR FROM coalesce(to_tm,'00:00'))::integer, 1)::varchar) AS key
     , course_id
     , course.title                                                                    AS course_name
     , section.id
     , term.term_id
     , section.seats_offered
     , CASE
           WHEN day_of_week = 1 THEN make_date(2018, 10, 21)
           WHEN day_of_week = 2 THEN make_date(2018, 10, 22)
           WHEN day_of_week = 3 THEN make_date(2018, 10, 23)
           WHEN day_of_week = 4 THEN make_date(2018, 10, 24)
           WHEN day_of_week = 5 THEN make_date(2018, 10, 25)
           WHEN day_of_week = 6 THEN make_date(2018, 10, 26)
           WHEN day_of_week = 7 THEN make_date(2018, 10, 27)
    END                                                                                AS day_of_week
     , from_tm
     , to_tm
     , course.cd                                                                       AS course_number
     , section.term_id                                                                 AS greendale_term_id
     , generate_series(extract(HOUR FROM coalesce(from_tm,'00:00'))::integer, extract(HOUR FROM coalesce(to_tm,'00:00'))::integer, 1)::varchar
     , coalesce(NULLIF(section.instructor_name,''),'Not Assigned')                     AS instructor
     , section.cd AS section_cd
FROM ds_campus_catsectiongr section
         JOIN ds_campus_catcoursegr course
              ON section.course_id = course.id
         JOIN ds_campus_gdterm term
              ON section.term_id = term.greendale_term_id
         LEFT JOIN ds_campus_catsectiontimegr sectiontime
              ON sectiontime.section_id = section.id;
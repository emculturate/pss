-- root_cause: POSTFIX_NOTNULL
-- path: minos/products/aps/transformations/insert_into_aps_eabacademicyearlkp.sql
-- lines: 4-79
-- statement_kind: INSERT
-- primary: REPORT_ERROR @ 78:19 token=NOTNULL
-- message: Line 77:19 - unexpected input: 'NOTNULL' in rule script: WHERE term.term_id NOTNULL
-- blocker_chain: POSTFIX_NOTNULL
-- residual:  (PASS_WITH_FINDINGS)
INSERT INTO aps_eabacademicyearlkp
( term_id
, term_desc
, term_type
, term_start_dt
, term_end_dt
, registration_start_dt
, registration_end_dt
, academic_year_code
, academic_year_desc
, eab_standard_term
, eab_academic_year
, eab_term
, eab_term_desc
, is_active)
SELECT  term.term_id                                                  as term_id
              , COALESCE(term_desc, description)
              , COALESCE(initcap(term_type), split_part(description, ' ', 1)) as term_type
              , min(COALESCE(term_start_dt, value1:: date))                   as term_start_dt
              , max(COALESCE(term_end_dt, value2:: date))                     as term_end_dt
              , registration_start_dt
              , registration_end_dt
              , academic_year_code
              , academic_year_desc
              , eab_standard_term
              , COALESCE(NULLIF(COALESCE(trim(termlkp.academic_year_code),
                                         trim(termlkp.academic_year_desc),
                                         trim(split_part(description, ' ', 2))), ''),
                         'Missing Value')                                     as eab_academic_year
              , COALESCE(NULLIF(COALESCE(trim(initcap(termlkp.term_type)),
                                         trim(initcap(split_part(description, ' ', 1)))), ''),
                         'Missing Value')                                     as eab_term
              , COALESCE((concat(COALESCE(initcap(termlkp.term_type),
                                          initcap(split_part(description, ' ', 1))), ' ',
                                 DATE_PART('year', COALESCE(termlkp.term_start_dt, ds_aps_instudentlkp.value1::date))
    ))
    , termlkp.term_desc, 'Missing Value')                                     as eab_term_desc
              , false
FROM (
         SELECT DISTINCT term_id
         FROM ds_aps_infacultycoursecredit
         UNION
         SELECT DISTINCT term_id
         FROM ds_aps_instudentcourses
         UNION
         --PLA
         SELECT DISTINCT term_code
         FROM ds_aps_sarstudentterm
         WHERE <global_turn_on_PLA> = 'PLA'
         UNION
         --Non PLA
         SELECT DISTINCT term_id
         FROM ds_aps_instudentprogsandcredit
         WHERE <global_turn_on_PLA> = 'Non PLA'
         UNION
         SELECT DISTINCT term_id
         FROM ds_aps_intermlkp termlkp
         where term_start_dt > current_date
           AND DATE_PART('year', term_start_dt) <=
               DATE_PART('year', (SELECT current_timestamp + interval '2 year'))
         UNION
         SELECT DISTINCT code
         FROM ds_aps_instudentlkp
         where value1::date > current_date
           AND DATE_PART('year', value1::date) <=
               DATE_PART('year', (SELECT current_timestamp + interval '2 year'))
           AND codetype IN ('TERM_CODES', 'TERM_ID')
     ) term
         LEFT JOIN ds_aps_intermlkp termlkp
                   ON term.term_id = termlkp.term_id
         LEFT JOIN ds_aps_instudentlkp
                   ON term.term_id = code
                       AND codetype IN ('TERM_CODES', 'TERM_ID')
         LEFT JOIN ds_aps_eabterm ON term.term_id = ds_aps_eabterm.term_id
WHERE term.term_id NOTNULL
GROUP BY 1,2,3,6,7,8,9,10,11,12,13,14;
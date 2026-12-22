-- root_cause: SEMANTIC:INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH
-- path: minos/products/campus/transformations/01_02_insert_gdterm.sql
-- lines: 1-39
-- statement_kind: INSERT
-- primary: INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH @ 1:28 token=
-- message: Statement 1 (l:1): Insert Mismatch: Target has 14 columns, Source has 1 columns, (l:1 c:28)
-- blocker_chain: SEMANTIC:INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH
-- residual: SEMANTIC:INSERT_TARGET_SOURCE_COLUMN_COUNT_MISMATCH (FAIL)
Insert into ds_campus_gdterm(
 term_id
,academic_year_cd
,academic_period_desc
,academic_start_dt
,academic_end_dt
,current_term_indicator
,upcoming_term_indicator
,current_term
,population_health_term
,greendale_term_id
,term_name
,term_name_ascending
,created_at
,updated_at)
SELECT      external_id as term_id,
            null as academic_year_cd,
            ds_campus_termgf.name as academic_period_desc,
            begin_date as academic_start_dt,
            end_date as academic_end_dt,
            case when end_date >= now() - interval '1 year' and begin_date <= now() then 'Yes' end as current_term_indicator,
            case when begin_date = next_term_start_dt then 'Yes' end  as upcoming_term_indicator,
            case when end_date >= now() - interval '1 year' and begin_date <= now() then ds_campus_termgf.name end as current_term,
            'Yes',
            gr.id as greendale_term_id,
            ds_campus_termgf.name as term_name,
            ds_campus_termgf.name as term_name_ascending,
            now(),
            now()
FROM        ds_campus_termgf
LEFT JOIN ds_campus_cattermgr gr
ON gr.nk=ds_campus_termgf.external_id
LEFT JOIN   (select MIN(begin_date) next_term_start_dt from ds_campus_termgf
            WHERE begin_date >now()) next_term_start
ON          next_term_start.next_term_start_dt  = ds_campus_termgf.begin_date
JOIN        (select count(*) term_count from ds_campus_gdterm) FoundationTerm
ON          FoundationTerm.term_count = 0
WHERE       begin_date >= now() - interval '6 year'
AND         end_date <  now() + interval '1 year';
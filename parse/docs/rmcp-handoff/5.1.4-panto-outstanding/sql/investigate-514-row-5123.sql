select 
stvterm.term_code as term_code
,stvterm.term_description as term_desc
,stvterm.academic_year_code as academic_year_code
,stvterm.academic_year_code as academic_year_desc
, CASE
    WHEN term_description LIKE '%%Fall%%' THEN 'Fall'
    WHEN term_description LIKE '%%Spring%%' THEN 'Spring'
    WHEN term_description LIKE '%%Summer%%' THEN 'Summer'
    WHEN term_description LIKE '%%Winter%%' THEN 'Winter'
    ELSE 'Unknown'
  END AS term_type
,coalesce(stvterm.term_start_date,sorrtrm.sorrtrm_start_date) as term_start_date
,coalesce(stvterm.term_end_date,sorrtrm.sorrtrm_end_date) as term_end_date
,current_date as create_date
,current_date as update_date
,TRUE as active_ind

from
<passthrough.[Banner].[Term Code Lookup STVTERM]> as stvterm

LEFT OUTER JOIN (
	SELECT sorrtrm.term_code
	, MIN(CAST(sorrtrm.term_start_date AS DATE)) AS sorrtrm_start_date
	, MAX(CAST(sorrtrm.term_end_date AS DATE)) AS sorrtrm_end_date
	FROM <passthrough.[Banner].[Web registration dates SORRTRM]> as sorrtrm
	GROUP BY sorrtrm.term_code
	) sorrtrm
	ON stvterm.term_code = sorrtrm.term_code

where 1=1 and stvterm.observation_tm > <PIT_START_TIME> and stvterm.observation_tm <= <PIT_END_TIME> and sorrtrm.observation_tm > <PIT_START_TIME> and sorrtrm.observation_tm <= <PIT_END_TIME>

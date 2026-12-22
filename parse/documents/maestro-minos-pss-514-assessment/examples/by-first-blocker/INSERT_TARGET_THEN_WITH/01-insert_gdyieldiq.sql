-- root_cause: INSERT_TARGET_THEN_WITH
-- path: minos/products/alrfao/transformations/insert_gdyieldiq.sql
-- lines: 3-54
-- statement_kind: INSERT
-- primary: REPORT_ERROR @ 15:5 token=surveyresponse_ytd_cte
-- message: Line 15:5 - unexpected input: 'surveyresponse_ytd_cte' in rule script: WITH surveyresponse_ytd_cte AS (
-- blocker_chain: INSERT_TARGET_THEN_WITH
-- residual:  (PASS)
INSERT INTO alrfao_gdyieldiq
(
	  yield_iq_hd_client_id_year_key
	, yield_rank
	, yield_rank_sort_order
	, yield_priority
	, priority_rpt_order
	, survey_response
	, survey_response_order
)


WITH surveyresponse_ytd_cte AS (
SELECT
	*
	, ROW_NUMBER() OVER (PARTITION BY potential_student_by_entry_term_key ORDER BY entry_term_survey_response_rank) AS survey_response_rank_ytd
FROM alrinsights_gdpotentialstudentbyentrytermsurveyresponsehistory
WHERE entry_term_survey_response_ly_ytd = 'true')

SELECT DISTINCT CONCAT(studententryterm1.hd_client_id, '-', EXTRACT(YEAR FROM studententryterm1.entry_year_date)) AS yield_iq_hd_client_id_year_key
	, NULL AS yield_rank
	, 9999 AS yield_rank_sort_order --default value 9999
	, NULL AS yield_priority
	, 9999 AS priority_rpt_order --default value 9999
	, surveyresponsehistory1.entry_term_survey_response AS survey_response
	, COALESCE(surveyresponse1.entry_term_survey_response_sort_order, 0) AS survey_response_order
FROM alrinsights_potentialstudentbyentryterm AS studententryterm1
LEFT JOIN alrinsights_gdpotentialstudentbyentrytermsurveyresponsehistory surveyresponsehistory1
	ON studententryterm1.potential_student_by_entry_term_key = surveyresponsehistory1.potential_student_by_entry_term_key
LEFT JOIN alrinsights_gdentrytermsurveyresponse AS surveyresponse1
	ON surveyresponsehistory1.entry_term_survey_response = surveyresponse1.entry_term_survey_response
WHERE COALESCE(surveyresponsehistory1.entry_term_survey_response_rank, 1) = 1
	AND studententryterm1.hd_client_id IS NOT NULL
	AND surveyresponsehistory1.entry_term_survey_response IS NOT NULL

UNION ALL

SELECT DISTINCT CONCAT(studententryterm2.hd_client_id, '-', EXTRACT(YEAR FROM studententryterm2.entry_year_date), 'YTD') AS yield_iq_hd_client_id_year_key
	, NULL AS yield_rank
	, 9999 AS yield_rank_sort_order --default value 9999
	, NULL AS yield_priority
	, 9999 AS priority_rpt_order --default value 9999
	, surveyresponsehistory2.entry_term_survey_response AS survey_response
	, COALESCE(surveyresponse2.entry_term_survey_response_sort_order, 0) AS survey_response_order
FROM alrinsights_potentialstudentbyentryterm AS studententryterm2
LEFT JOIN surveyresponse_ytd_cte surveyresponsehistory2
	ON studententryterm2.potential_student_by_entry_term_key = surveyresponsehistory2.potential_student_by_entry_term_key
LEFT JOIN alrinsights_gdentrytermsurveyresponse AS surveyresponse2
	ON surveyresponsehistory2.entry_term_survey_response = surveyresponse2.entry_term_survey_response
WHERE COALESCE(surveyresponsehistory2.survey_response_rank_ytd, 1) = 1
	AND studententryterm2.hd_client_id IS NOT NULL
	AND surveyresponsehistory2.entry_term_survey_response IS NOT NULL;
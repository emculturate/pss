-- root_cause: E_ESCAPE_STRING
-- path: pas_ad_hoc_scripts/release_scripts/aps_r3/APS_R3_TempMappingUpdate.sql
-- lines: 4-9
-- statement_kind: SELECT
-- primary: REPORT_ERROR @ 5:58 token='\t'
-- message: Line 5:58 - unexpected input: ''\t'' in rule script: SELECT format('%L, # %s %s',project_id, internal_name, E'\t') list_item, internal_name
-- blocker_chain: E_ESCAPE_STRING
-- residual:  (PASS)
SELECT list_item FROM (
  SELECT format('%L, # %s %s',project_id, internal_name, E'\t') list_item, internal_name
  FROM public.gd_manager_gooddataproject
  WHERE master_project_id = 'aqtg275qjq9xnqzzu93h98k58qr0c27d'
  ORDER BY internal_name
) a;
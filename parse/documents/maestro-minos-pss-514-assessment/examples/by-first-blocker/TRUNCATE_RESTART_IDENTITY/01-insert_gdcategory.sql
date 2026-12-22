-- root_cause: TRUNCATE_RESTART_IDENTITY
-- path: minos/products/alrfaa/transformations/insert_gdcategory.sql
-- lines: 1-1
-- statement_kind: TRUNCATE
-- primary: REPORT_ERROR @ 1:33 token=RESTART
-- message: Line 1:33 - unexpected input: 'RESTART' in rule script: TRUNCATE TABLE alrfaa_gdcategory RESTART IDENTITY
-- blocker_chain: TRUNCATE_RESTART_IDENTITY
-- residual:  (PASS)
TRUNCATE TABLE alrfaa_gdcategory RESTART IDENTITY;
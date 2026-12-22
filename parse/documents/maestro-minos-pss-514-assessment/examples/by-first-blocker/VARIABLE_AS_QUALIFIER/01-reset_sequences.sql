-- root_cause: VARIABLE_AS_QUALIFIER
-- path: pas_ad_hoc_scripts/SQL/reset_sequences.sql
-- lines: 1-1
-- statement_kind: SELECT
-- primary: REPORT_ERROR @ 1:88 token=.
-- message: Line 1:88 - unexpected input: '.' in rule script: SELECT setval('{to_member}.{table}_id_seq', COALESCE((SELECT MAX(id) +1 FROM <to_member>.<table>),1), false)
-- blocker_chain: VARIABLE_AS_QUALIFIER > VARIABLE_IN_QUALIFIED_NAME
-- residual: VARIABLE_IN_QUALIFIED_NAME (FAIL)
SELECT setval('<to_member>.<table>_id_seq', COALESCE((SELECT MAX(id) +1 FROM <to_member>.<table>),1), false);
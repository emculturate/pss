-- root_cause: SET_SESSION
-- path: minos/data_tests/validate_the_all_withdrawn.sql
-- lines: 13-13
-- statement_kind: SET
-- primary: REPORT_ERROR @ 13:0 token=SET
-- message: Line 13:0 - unexpected input: 'SET' in rule script: SET SEARCH_PATH to samford
-- blocker_chain: SET_SESSION
-- residual: SET_SESSION (FAIL)
SET SEARCH_PATH  to samford;
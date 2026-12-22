-- root_cause: CREATE_INDEX_VARIANT
-- path: minos/products/aps/transformations/insert_into_aps_gdfacultycoursecredit_from_sc.sql
-- lines: 116-117
-- statement_kind: CREATE
-- primary: REPORT_ERROR @ 117:0 token=WHERE
-- message: Line 4:0 - unexpected input: 'WHERE' in rule script: WHERE <custom_insert_into_aps_gdfacultycoursecredit_from_sc> = 'false'
-- blocker_chain: CREATE_INDEX_VARIANT
-- residual: CREATE_INDEX_VARIANT (FAIL)
CREATE INDEX idx_aps_gdfacultycoursecredit_course on aps_gdfacultycoursecredit (course_lookup_joinkey)
WHERE <custom_insert_into_aps_gdfacultycoursecredit_from_sc> = 'false';
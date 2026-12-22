-- root_cause: PSQL_VARIABLE
-- path: redash/utils/sync_default_group_permissions.sql
-- lines: 41-47
-- statement_kind: DELETE
-- primary: REPORT_ERROR @ 46:42 token=:
-- message: Line 11:42 - unexpected input: ':' in rule script: WHERE g.name = 'default' AND o.slug = :'org_slug'
-- blocker_chain: PSQL_VARIABLE
-- residual: PSQL_VARIABLE (FAIL)
DELETE FROM data_source_groups
WHERE group_id = (
    SELECT g.id
    FROM groups g
    JOIN organizations o ON o.id = g.org_id
    WHERE g.name = 'default' AND o.slug = :'org_slug'
);
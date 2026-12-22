-- root_cause: PSQL_META_COMMAND
-- path: redash/utils/sync_default_group_permissions.sql
-- lines: 30-36
-- statement_kind: \
-- primary: REPORT_ERROR @ 30:1 token=set
-- message: Line 30:1 - unexpected input: 'set' in rule script: \set ON_ERROR_STOP on
-- blocker_chain: PSQL_META_COMMAND
-- residual: PSQL_META_COMMAND (FAIL)
\set ON_ERROR_STOP on

-- Reset `default` group permissions to the browse-only allowlist.
UPDATE groups
SET permissions = ARRAY['list_dashboards', 'list_data_sources', 'view_query']::text[]
WHERE name = 'default'
  AND org_id = (SELECT id FROM organizations WHERE slug = :'org_slug');
# MAESTRO / minos Postgres fleet — PSS 5.1.4 assessment (2026-12-22)

Packaged evidence from running **`pss-parse-5.1.4-1`** against every `.sql` file in the MAESTRO workspace (`maestro-workspace`, minos transformation fleet). Assessment driver: Minos `pss_assessment/run_assessment.js` (SCRIPT + per-statement `SQL` endpoints).

## Files in this folder

| File | Purpose |
|------|---------|
| [REPORT.md](./REPORT.md) | Full fleet summary, root-cause tables, semantic failures, neutralization caveats |
| [INDEX.md](./INDEX.md) | Index of copied SQL examples by blocker category |
| [PACKAGE_README.md](./PACKAGE_README.md) | Original package layout (`examples/`, CSVs at source) |
| [run_meta.json](./run_meta.json) | Parser JAR, statement/file counts, timing |

## External handoff vs in-repo copy

The **full** handoff tree is `maestro_pss-parser-workplan-evidence/package/` (sibling to the `pss` repo). It is the complete bundle besides row-level CSVs:

| In external `package/` | In this repo folder |
|---------------------|---------------------|
| `REPORT.md`, `INDEX.md`, `INDEX.json` | Copied |
| `examples/by-first-blocker/` (~3 SQL per root cause) | **One canonical `.sql` per label** (45 folders) — see [TEST_FIXTURE_INDEX.md](./TEST_FIXTURE_INDEX.md) |
| `examples/neutralization-chains/` (45 chains) | Not copied (large); paths in external `package/` / Minos export |
| `examples/by-residual-blocker/`, `examples/semantic-parse-ok/` | Not copied |

**Minos tool (updated):** [TOOLING.md](./TOOLING.md) — `tools/pss-compatibility-assessment/` adds classifier labels (`REGEX_MATCH_OPERATOR`, `SUBSTRING_REGEX_2ARG`, `PARENTHESIZED_WITH_QUERY`, `CREATE_TABLE_IF_NOT_EXISTS`, refined `INSERT_TARGET_THEN_WITH`). Re-run assessment + `export_workplan_package.js` to refresh counts and examples.

**Not in `package/`:** `statements.csv`, `diagnostics.csv`, … — generated under Minos `tools/pss-compatibility-assessment/report/` (4427 diagnostic rows on the full baseline run). The fleet [REPORT.md](./REPORT.md) root-cause table predates four probe-only labels; the workplan appendix lists **39** grammar/lexer targets including classifier extensions.

## Workplan

Parser delivery sequencing and blocker → entry mapping: [sql-grammar-5.1.5-workplan.md](../sql-grammar-5.1.5-workplan.md) **Entry 19**.
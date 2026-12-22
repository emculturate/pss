# MAESTRO / minos Postgres fleet — PSS 5.1.4 assessment (2026-12-22)

Packaged evidence from running **`pss-parse-5.1.4-1`** against every `.sql` file in the MAESTRO workspace (`maestro-workspace`, minos transformation fleet). Assessment driver: Minos `pss_assessment/run_assessment.js` (SCRIPT + per-statement `SQL` endpoints).

## Files in this folder

| File | Purpose |
|------|---------|
| [REPORT.md](./REPORT.md) | Full fleet summary, root-cause tables, semantic failures, neutralization caveats |
| [INDEX.md](./INDEX.md) | Index of copied SQL examples by blocker category |
| [PACKAGE_README.md](./PACKAGE_README.md) | Original package layout (`examples/`, CSVs at source) |
| [run_meta.json](./run_meta.json) | Parser JAR, statement/file counts, timing |

## Evidence zip vs in-repo copy

The **zip** (`pss-parser-workplan-evidence-2026-12-22.zip`, ~682 entries) is the complete handoff besides row-level CSVs:

| In zip (`package/`) | In this repo folder |
|---------------------|---------------------|
| `REPORT.md`, `INDEX.md`, `INDEX.json` | Copied |
| `examples/by-first-blocker/` (~3 SQL files per root cause) | One canonical file for `INSERT_TARGET_THEN_WITH` under `examples/` |
| `examples/neutralization-chains/` (45 chains: `00-original.sql`, stepped rewrites, `CHAIN.md`) | Not copied (large) |
| `examples/by-residual-blocker/`, `examples/semantic-parse-ok/` | Not copied |

**Not in the zip:** `files.csv`, `statements.csv`, `diagnostics.csv`, `raw_diagnostics.jsonl` — generated under Minos `pss_assessment/report/` when re-running the assessment (see **Reproduce** in [REPORT.md](./REPORT.md)). Those files list **every** statement, blocker chain, and diagnostic (4427 diagnostic rows on the baseline run); the REPORT aggregates **35** distinct **grammar/lexer** gap labels plus semantic and out-of-scope buckets.

## Workplan

Parser delivery sequencing and blocker → entry mapping: [sql-grammar-5.1.5-workplan.md](../sql-grammar-5.1.5-workplan.md) **Entry 19**.
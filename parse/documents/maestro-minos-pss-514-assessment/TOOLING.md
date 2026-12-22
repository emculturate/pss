# Minos `pss-compatibility-assessment` (source tool)

The assessment that produced this evidence lives in the Minos repository at `tools/pss-compatibility-assessment/` (also mirrored under `maestro_pss-parser-workplan-evidence/pss-compatibility-assessment/` next to this PSS repo).

## Commands

From Minos repo root (full `maestro-workspace` scan, ~100s):

```bash
node tools/pss-compatibility-assessment/run_assessment.js
python3 tools/pss-compatibility-assessment/build_report.py
```

Outputs: `tools/pss-compatibility-assessment/report/` (`REPORT.md`, `files.csv`, `statements.csv`, `diagnostics.csv`, `raw_diagnostics.jsonl`, `run_meta.json`).

Export a workplan package (examples + copied `REPORT.md`):

```bash
node tools/pss-compatibility-assessment/export_workplan_package.js \
  --report-dir /path/to/report \
  --workspace /path/to/maestro-workspace \
  --out /path/to/out/package
```

## Classifier updates (Dec 2026)

`rootcause.js` / `build_report.py` label grammar gaps for the 5.1.5 workplan. Labels added or refined after the initial fleet drop include:

| Label | Postgres construct |
|-------|-------------------|
| `INSERT_TARGET_THEN_WITH` | `INSERT INTO t (cols…) WITH cte AS (…) SELECT …` |
| `CREATE_TABLE_IF_NOT_EXISTS` | `CREATE TABLE IF NOT EXISTS` |
| `SUBSTRING_REGEX_2ARG` | `SUBSTRING(expr, 'pattern')` (two-argument regex form) |
| `REGEX_MATCH_OPERATOR` | `~`, `~*`, `!~`, `!~*` |
| `PARENTHESIZED_WITH_QUERY` | `(WITH … SELECT …)` whole query in parentheses |

A **data_tests** probe run (3 files, 19 statements) exercises `CAST_IN_VALUES`, `DISTINCT_ON` + `ORDER_BY_IS_NULL`, `SELECT_WHERE_WITHOUT_FROM` + residual `OTHER_SYNTAX`, and semantic `term_boundaries` cases — see `examples/by-first-blocker/` copies from the full fleet plus `probe-data_tests-summary.md`.

## Regression fixture layout in this repo

| Path | Use |
|------|-----|
| [TEST_FIXTURE_INDEX.md](./TEST_FIXTURE_INDEX.md) | Blocker label → Java test class → example SQL file |
| [examples/by-first-blocker/](./examples/by-first-blocker/) | One canonical `.sql` per blocker (+ `_summary.txt` counts) |
| [examples/INSERT_TARGET_THEN_WITH/](./examples/INSERT_TARGET_THEN_WITH/) | Extra insert+CTE example (`insert_gdyieldiq`) |
| [REPORT.md](./REPORT.md) | Full fleet aggregate (1192 files, 1952 statements, 5.1.4 baseline) |

Neutralization chains and additional examples remain in the zip / exported `package/examples/neutralization-chains/`.
# PSS parser workplan evidence (Minos / MAESTRO SQL)

Packaged from the PSS 5.1.4 compatibility assessment (`run_assessment.js`).

## Contents

- `REPORT.md` — full assessment summary from the fleet run
- `run_meta.json` — parser JAR path, workspace root, counts
- `examples/by-first-blocker/` — failing statement text grouped by **first** root cause (~3 examples each)
- `examples/neutralization-chains/` — statements where multiple constructs blocked parsing; each folder has `00-original.sql`, stepped `NN-after-<CATEGORY>.sql`, and `CHAIN.md`
- `examples/by-residual-blocker/` — what still failed after stripping earlier blockers
- `examples/semantic-parse-ok/` — SQL that **parsed** but triggered semantic / lineage FATals

Placeholders: Medusa `{bit}` markers were converted to `<bit>` for PSS (code positions only).

## Assessment scope

Workspace scanned: `/Users/ghowe/Development/maestro-workspace`

Report CSV source: `/Users/ghowe/Development/maestro-workspace/pss_assessment/report`

Generated: 2026-12-22T13:35:07.441Z

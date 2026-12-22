# SQL grammar and walker — 5.1.5 master workplan

**API / docs version target:** `5.1.5` (coordinate with parent `pss-parent` / `pss-parse` artifact when shipping)  
**Branch context:** `Winter-2027-Extensions` (continues 5.1.5 open work; historical delivery on `Fall-2026-Extensions`)  
**Primary code:** `parse/src/main/antlr4/sql/SQLSelectParser.g4`, `SqlParseEventWalker.java`, `SqlParseSymbolTreeHelper.java`, `generators/SQLStatementGenerator.java`  
**Status:** Active — open entries below  
**Audience:** PSS parser maintainers, Panto / Query Tool consumers

**This file is the single planning source** for open parser, grammar, walker, generator, hygiene, release-gate, and documented author-remediation work after the **5.1.4** implementation scope closed (owner decision 2026-12-08). Historical delivery evidence for 5.1.4 remains in [sql-grammar-5.1.4-workplan.md](./sql-grammar-5.1.4-workplan.md) (read-only archive).

**Consolidation date:** 2026-12-11 — items were moved here from the 5.1.4 master plan, [sql-grammar-future-enhancements-workplan.md](./sql-grammar-future-enhancements-workplan.md), RMCP handoff release gates, and [panto-template-remediation-5.1.4.md](./panto-template-remediation-5.1.4.md).

**Lexer golden policy:** `.cursor/rules/lexer-token-id-golden-policy.mdc`  
**Grammar changelog (5.1.4 baseline):** [sql-grammar-extensions-since-2026-01-01.md](./sql-grammar-extensions-since-2026-01-01.md)

---

## Legacy entry mapping (5.1.4 / future-enhancements → 5.1.5)

| 5.1.5 Entry | Former location | Topic |
|-------------|-----------------|-------|
| **1** | 5.1.4 wrap-up sequence | 5.1.4 release verification, corpus compare, RMCP acceptance, publication gate |
| **2** | 5.1.4 Entry **1** Slice **E** + generator deferral | PostgreSQL datetime families + datetime `SQLStatementGenerator` |
| **3** | future-enh **1** | Snowflake aggregate signatures |
| **4** | future-enh **2** | PIVOT static numeric selectors |
| **5** | future-enh **3** | Tuple endpoint + relational modifier parity |
| **6** | future-enh **4** | String-literal escapes (+ optional dollar-quoting) |
| **7** | 5.1.4 Entry **4** deferred | `LATERAL_FLATTEN` compatibility |
| **8** | 5.1.4 Entry **5** | Simple Jinja / dbt |
| **9** | 5.1.4 Entry **6** | Deep Jinja / SCRIPT |
| **10** | 5.1.4 Entry **7** deferred | Panto type × endpoint exhaustive tests |
| **11** | 5.1.4 Entry **8** | Panto cardinality / grammar-safe expansion |
| **12** | 5.1.4 Entry **9** | DDL structured options |
| **13** | 5.1.4 Entry **10** | SQL statement generator expansion |
| **14** | 5.1.4 Entry **15** | Scope-aware join-extension deferral |
| **15** | 5.1.4 Entry **24** follow-up | IN-list merge caller audit |
| **16** | 5.1.4 Entry **29** | Structured lineage + `_symbol_query_ref` |
| **17** | panto-template-remediation | Author remediation for classified extract rows |
| **18** | consolidation worklist optional | Deferred PIVOT large-sample goldens |
| **19** | MAESTRO minos Postgres fleet assessment (2026-12-22) | Corpus-driven Postgres / Snowflake gaps |
| **20** | Pagoda runtime Postgres query corpus (not yet extracted) | Second Postgres fleet; 5.1.5 completion gate |

**Corpus evidence (2026-12-22):** [maestro-minos-pss-514-assessment/](./maestro-minos-pss-514-assessment/) — 5.1.4 replay of 1952 MAESTRO SQL statements; drives **Entry 19** phasing and cross-links **Entries 2–7** and **12**. Regression fixtures: [TEST_FIXTURE_INDEX.md](./maestro-minos-pss-514-assessment/TEST_FIXTURE_INDEX.md); Minos runner: [TOOLING.md](./maestro-minos-pss-514-assessment/TOOLING.md).

**Not in repo yet:** SQL that the **Pagoda product** runs against **PostgreSQL** at runtime (distinct from the **Panto `Pagoda` domain**, which is Snowflake-oriented bound queries and snippets in the live extract). **Entry 20** and **Entry 1** closeout require extracting that corpus and running compatibility assessment before treating 5.1.5 Postgres coverage as complete.

**RMCP timeout/degradation pack:** [parse/docs/rmcp-handoff/5.1.4-panto-outstanding/](../docs/rmcp-handoff/5.1.4-panto-outstanding/) — **closed** per [remaining-work-sequence.md](../docs/rmcp-handoff/5.1.4-panto-outstanding/remaining-work-sequence.md). No parser rows remain open there; Entries **30–31** adjudication is complete in the 5.1.4 archive.

---

## Progress tracker (open work)

| Entry | Feature | Kind | Status |
|-------|---------|------|--------|
| **1** | 5.1.4 release verification & corpus gates | Release / test | **Not started** |
| **2** | Datetime Slice E (Postgres) + generator | Enhancement | **Not started** |
| **3** | Snowflake aggregate signatures | Enhancement | **Not started** |
| **4** | PIVOT static numeric selectors | Enhancement | **Not started** |
| **5** | Tuple endpoint relational-modifier parity | Enhancement | **Not started** (after **4**) |
| **6** | String-literal escapes / dollar quotes | Enhancement / lexer | **Not started** |
| **7** | `LATERAL_FLATTEN` compatibility | Enhancement | **Not started** |
| **8** | Simple Jinja / dbt | Enhancement | **Not started** |
| **9** | Deep Jinja / SCRIPT *(optional)* | Enhancement | **Not started** (after **8**) |
| **10** | Panto type × endpoint test matrix | Test / docs | **Not started** |
| **11** | Panto cardinality & AST expansion | Enhancement (exploratory) | **Not started** |
| **12** | DDL structured options | Enhancement | **Not started** (product-triggered) |
| **13** | SQL statement generator completion | Enhancement | **Not started** (milestone ✅) |
| **14** | Scope-aware join-extension deferral | Enhancement | **Not started** |
| **15** | Entry 24 IN-list caller audit | Hygiene / hardening | **Not started** |
| **16** | Parser structured lineage & explain | Enhancement / consumer | **Not started** |
| **17** | Panto template author remediation | Author / product | **Tracking** — patterns 1–7 |
| **18** | Deferred PIVOT large-sample goldens | Test (optional) | **Optional** |
| **19** | MAESTRO minos Postgres transformation fleet | Corpus / enhancement | **Not started** |
| **20** | Pagoda runtime Postgres query corpus + assessment | Corpus / gate | **Not started** |

---

## PostgreSQL / Snowflake dialect syntax — standard enhancement workflow

**Applies to:** every **Postgres-targeted** grammar, lexer, walker, or generator change (**Entries 2, 3, 6, 12, 19**, and any new blocker opened from **Entry 20**). Agents and maintainers follow this in addition to the sample SQL from a fleet fixture or ticket.

### 1 — Scope the clause family from Postgres, not from the fixture alone

- Treat the fleet or ticket **sample query** as proof of demand, not as the full grammar target.
- Research the **complete PostgreSQL syntax** for the clause or expression family (official PostgreSQL documentation BNF / syntax diagrams; note version assumptions in the workplan sub-step).
- Break delivery into **enumerated steps and substeps** in the owning Entry (e.g. 19.2a before 19.2b): each sub-step names productions to add or extend, endpoint behavior (SCRIPT vs SQL), and acceptance SQL (fleet canonical + synthetic edge cases).
- Add or extend regression tests so **each sub-step** has at least one dedicated test method before marking the sub-step done.

### 2 — Snowflake symmetry and gap surfacing

- For the same **clause family**, survey **comparable Snowflake** syntax (Snowflake SQL reference and existing `snowflake_*` / shared productions in `SQLSelectParser.g4`).
- Record **feature equivalence gaps** in the Entry: Postgres-only forms, Snowflake-only forms, and shared ANSI shapes. Where Snowflake lacks a Postgres construct, either open a bounded enhancement (often **Entry 3**, **6**, or **12**) or document explicit deferral with rationale — do not assume “Snowflake never had this” without checking the grammar.
- When symmetry work is in scope, add a short **“Snowflake follow-up”** bullet to the same sub-step or cross-link the target Entry.

### 3 — Dialect warnings (`SqlGrammarDialectRuleRegistry`)

- For **every Postgres-only** parse path introduced or completed in the sub-step, register **statement / position dialect affinity** and assert **Postgres-target warnings** at the source position in walker or parser-access tests (mixed Snowflake + Postgres in one statement remains **FATAL** per Entry **1**).
- For each Postgres variation that uses **different syntax from Snowflake** for the same conceptual feature, ensure the Postgres path emits the expected **dialect warning**, not silent parse-as-generic-SQL.
- When Step 2 uncovers **existing Snowflake-only** syntax that was parsed without dialect attribution because Postgres parity had not been compared, add **Snowflake dialect warnings** for those paths in the same change set or a linked sub-step — do not leave asymmetric surfaces unlabeled.
- Update [sql-grammar-extensions-since-2026-01-01.md](./sql-grammar-extensions-since-2026-01-01.md) when user-visible dialect or grammar coverage changes.

---

## How to add an entry

1. Add a row to the progress tracker.
2. Add `## Entry N — …` with goals, phases, acceptance, out of scope, and links to briefs.
3. Do not reopen [sql-grammar-5.1.4-workplan.md](./sql-grammar-5.1.4-workplan.md) for new open work.

---

## Entry 1 — 5.1.4 release verification and corpus gates

**Status:** Not started — release verification for the **5.1.5-1** line (Maven coordinates bumped 2026-12-11).

**Current build artifacts (this branch):** `pss-parse-5.1.5-1-fat.jar`, `pss-parse-docs-5.1.5-1.jar`, and agent-kit ZIP under each module's `target/`.

**Baseline candidate (historical):** 5.1.4 fat jar + docs **5.1.4-1** built 2026-11-21; checksums recorded in the 5.1.4 workplan archive.

### Wrap-up sequence

### Wrap-up sequence — local candidate first; Archiva publication on hold

**Owner direction (2026-11-19):** generate the parser and companion
documentation JARs locally for manual integration and testing in the RMCP
extension project. **Do not publish to Archiva until the owner explicitly
authorizes that separate step.** A successful local build or RMCP test result
does not itself authorize publication.

Do not begin a new final candidate build until the branch-scope sequence above
is complete and its default accuracy gate is green. Earlier candidate records
below remain historical evidence only and are superseded by the eventual final
Fall closeout candidate.

1. [ ] **Prepare and verify the local candidate.** Finish consumer/release
   documentation and the remaining frozen-corpus comparison using the existing
   accepted dispositions. Build the parser and docs together from the repository
   root with `mvn -Prelease-tests clean verify`; inspect the
   packaged artifacts and documentation manifest. This is local packaging and
   verification, not publication. Pause `java.autobuild.enabled` before the
   build and restore its prior value afterward, even on failure or cancellation;
   see [local release instructions](../../README.md#local-release-jars).
   Standard `target/` directories are authoritative for release JARs;
   `target-maven/` remains for isolated testing. Principal handoff artifacts:
   - `parse/target/pss-parse-5.1.4-1-fat.jar`
   - `pss-parse-docs/target/pss-parse-docs-5.1.4-1.jar`
   - `pss-parse-docs/target/pss-parse-docs-5.1.4-1-agent-kit.zip`
     (optional workspace-installable consumer documentation; generated by the
     docs module's `package` phase alongside the documentation JAR)
   Record the source revision and artifact SHA-256 checksums for the candidate.

   **Local build complete — 2026-11-19 10:42:30 -05:00:** the initial reactor
   build used `mvn -Pisolated-build,release-tests clean verify` and succeeded
   with **4,311 reported, 4,271 passed, 40 skipped, zero
   failures/errors**; the release profile enabled the slow regressions.
   Both artifact versions are `5.1.4-1`; the docs API version is `5.1.4`.
   All eight bundled guides match their canonical sources, and the parser
   includes its runtime dependencies and Java 17-compatible walker bytecode.
   Candidate source matches `cfcb948` (the only commit during the build
   changed this rollout plan, not parser or bundled-doc sources).
   The verified JARs were subsequently relocated byte-for-byte to the standard
   `target/` handoff paths above, removing their isolated-output copies without
   another build or any checksum change.

   **Documentation-only refresh — 2026-11-19 11:01:48 -05:00:**
   `mvn -pl pss-parse-docs package` regenerated the documentation JAR and
   added the optional agent-kit ZIP. All eight ZIP guides were verified
   byte-for-byte against both canonical sources and the documentation JAR;
   manifest identity, filtered bootstrap links, and ZIP integrity passed.
   The parser JAR and its release-test evidence above are unchanged.
   The table below records the current handoff checksums, including the
   refreshed documentation JAR. A subsequent docs-only rebuild at
   **11:58:54 -05:00** renamed the kit bootstrap to
   `PSS-PARSER-AGENT-KIT.md` to avoid collisions with other libraries' kits;
   the updated instruction pointer, all eight guides, and ZIP integrity
   were verified again without changing the parser candidate.

   | Handoff artifact | SHA-256 (superseded by 2026-11-21 row when integrating) |
   |------------------|---------|
   | `pss-parse-5.1.4-1-fat.jar` | `4b7cde697d03cc5fc80189ab3797ff87ff13a46cd91e3890a09b0da0fa6ce3cf` |
   | `pss-parse-docs-5.1.4-1.jar` | `0bce15cc616f71d2bc469a420effbf071af5867921c693cd43e3a5ef990197d1` |
   | `pss-parse-docs-5.1.4-1-agent-kit.zip` | `5012eadf8bc8290d916312efacd9fe817cd6638049527df6f91e7836680b48f0` |

   **Local release candidate — 2026-11-21 11:19:48 -05:00 (Entries 21–27):**
   after the Fall remediation accuracy gate, `mvn -Pisolated-build,release-tests
   clean verify` succeeded with **5,488 reported, 0 failures, 0 errors, 40
   skipped** (release profile). Candidate source **`167b22a`**. Fat JAR and
   docs/agent-kit were relocated from `target-maven/` to the standard `target/`
   handoff paths (byte-for-byte). The first same-day attempt at
   `mvn -Prelease-tests clean verify` without isolation failed when the IDE
   Java language server wrote Eclipse stub classes into `parse/target/` during
   the long test phase; keep `java.autobuild.enabled` false or use
   `-Pisolated-build` for release verification when the IDE is open.

   | Handoff artifact | SHA-256 |
   |------------------|---------|
   | `pss-parse-5.1.4-1-fat.jar` | `549b34860846d733e2200f26b330ac9d146876729a3278b7b7d945cf2520f706` |
   | `pss-parse-docs-5.1.4-1.jar` | `ddce8e37172f8527cbbd5c6613e084a6cd931da34e87046e5e56e0d7d39be086` |
   | `pss-parse-docs-5.1.4-1-agent-kit.zip` | `552cb002ada23ae0abc61cc7d473d4406c040bd881f58d4d9b0ec55549d44a5c` |

   Log: `.tmp/release-candidate-isolated-2026-11-21.log`. No Maven install,
   deploy, or Archiva upload.

   The standard parser and test JARs were also generated locally. No Maven
   install, deploy or repository upload was performed. This completes the
   local packaging/test portion only; the separate frozen-corpus comparison
   and final release sign-off remain open.

2. [ ] **Owner-managed RMCP integration and acceptance.** The owner manually
   integrates the local JARs into the RMCP extension project, runs additional
   tests and reports the results. Await that feedback before final sign-off.
3. [ ] **Resolve any RMCP findings locally.** If changes are needed, fix and
   validate them, regenerate the local parser/docs candidate and repeat RMCP
   acceptance. Keep the existing unpublished `5.1.4-1` Maven coordinates
   (API/docs version `5.1.4`) during these iterations; do not increment the
   artifact version merely because another local candidate was built.
   Record new checksums after every rebuild.

   **RMCP datetime findings (2026-11-19):** DATE_PART comma and EXTRACT
   comma now use dedicated metadata rules, preventing bare date parts from
   becoming source columns. TIME_SLICE also accepts the existing END token
   as a bare boundary, consistent with START and quoted boundaries.
   [SqlEventWalkerDatetimeMetadataTests](../src/test/java/sql/walker/SqlEventWalkerDatetimeMetadataTests.java)
   adds 578 independent six-golden cases, exact diagnostics, and direct-walker/
   production-access parity across 14 function names. The seven-suite datetime
   selection passed **1,090 tests, zero failures/errors/skips**. Running the new
   suite against the unchanged local release JAR produced **141 failures out
   of 578**, confined to the extraction-comma cases and bare END. All **479**
   official lexer constant declarations match that JAR. The release JARs above
   have **not** been rebuilt with these fixes. Contextual-keyword findings
   are covered by the follow-up below. The owner confirmed that the
   malformed-SQL findings require RMCP expectation changes, not parser
   changes; the earlier recovery edits and corresponding test edits were
   reverted, preserving existing 5.1.4 recovery behavior.

   **RMCP contextual-name follow-up (2026-11-19):** Audited all **128** late
   word keywords. Added the **31** previously omitted words to the shared
   name allowlist, including MODE/TRUNCATE, string-function names, table-
   function argument names, extraction fields, QUALIFY/LATERAL, SETS/WITHIN,
   and the legacy QUERY_HSTORY spelling. Qualified wildcards now use the same
   identifier rule, with no change to their AST shape. Fixed internal query-
   scope prefix collisions exposed by physical/alias names such as
   `query_hstory` and `delete`.
   [SqlEventWalkerContextualKeywordTests](../src/test/java/sql/walker/SqlEventWalkerContextualKeywordTests.java)
   adds **517** independent six-golden cases, exact diagnostics, production-
   access parity, and the four original MODE/TRUNCATE RMCP queries. The
   ten-suite focused selection passed **1,845 tests, zero failures/errors/
   skips**. The first full run caught an implicit-alias ambiguity in the
   existing `QUALIFY <condition>` template form. Corrected clause precedence
   and added guards for all three variable-token forms; the subsequent
   keyword/predicate/QUALIFY selection passed **642 tests, zero failures/
   errors/skips**. All **479** lexer constant declarations remain unchanged.
   After reverting those recovery changes, the full parser release selection
   (`mvn -f parse/pom.xml -Pisolated-build,release-tests test`) passed:
   **5,406 reported; 5,366 passed, 40 skipped, zero failures/errors**
   (exit 0). This includes both new regression suites.
   No release JAR rebuild or publication was performed.

4. [ ] **Separate publication gate — BLOCKED pending explicit authorization.**
   After RMCP acceptance, obtain the owner's explicit instruction to publish
   to Archiva. Until then, do not run Maven `deploy`, direct repository uploads
   or any publishing automation. Publish the exact approved candidate; if
   publication requires a rebuild, revalidate that candidate before upload.

### Extract / corpus re-test (datetime closeout gate)

### Extract/corpus re-test required before Entry 1 closes

Use a rebuilt 5.1.4 fat jar and re-run both 11-10-2026 extracts through their correct endpoints:

**Additional RMCP evidence (2026-11-19):** use the strict
[query assessment](<./514 defect and enhancement requirements/queries/rmcp-strict-queries-latest.md>)
and [snippet assessment](<./514 defect and enhancement requirements/snippets/rmcp-strict-snippets-latest.md>).
The detailed dated query and snippet comparisons in that directory's
`queries/` and `snippets/` subdirectories are local-only corpus artifacts and
are not included in the repository checkpoint; their corresponding
`*-latest.md` copies were byte-identical when reviewed. These are historical inventories, not a
current-candidate validation or proof that every tagged difference is a defect.
Adjudicate findings against the current contract and existing dispositions;
the [interface-loss audit](<./514 defect and enhancement requirements/interface-loss-audit.md>)
classifies snippet 35573 and bound rows 1535/1539 as false positives or
improvements, not parser defects. Track any remaining unadjudicated material
findings rather than accepting or rejecting all differences by tag.

1. Parse every record in `bound_queries_11-10-2026.csv` through `SQL`.
2. Parse every record in `snippets-11-10-2026.csv` through the endpoint implied by its type (`COLUMN`, `PREDICAND`, `CONDITION`, `TUPLE`, `QUERY`, `JOIN_EXTENSION`, `IN_LIST`, etc.), using the same endpoint-input normalization as the prior 5.0.0-3 vs 5.1.4-1 comparison.
3. Re-test every bound-query or snippet record that previously failed on 5.1.4 but succeeded on 5.0.0-3; identify date/time cases separately from unrelated author errors and Entries 16/18.
4. q5866 must lose its FATAL, and `year` must be absent from its table dictionary, query dictionary, unresolved-reference diagnostics, and lineage.
5. Search both extracts for every function and part/alias listed in the Entry 1 matrices. For each match, verify that the part is not collected as a column and that target-only constructs produce the expected Snowflake/Postgres statement flag.

**Related artifacts:** [panto-template-remediation-5.1.4.md](./panto-template-remediation-5.1.4.md), RMCP strict assessments under `514 defect and enhancement requirements/`, MAESTRO/minos fleet under [maestro-minos-pss-514-assessment/](./maestro-minos-pss-514-assessment/) (**Entry 19**).

**MAESTRO fleet gate (add to closeout):** after grammar slices land, re-run the Minos assessment (`run_assessment.js`) against `maestro-workspace` with the shipping parser JAR; compare statement pass rate, first-blocker counts, and residual semantic rows to [REPORT.md](./maestro-minos-pss-514-assessment/REPORT.md) baseline (43% pass on 5.1.4; 635/1105 failures neutralizable on grammar alone).

**Pagoda runtime Postgres corpus gate (5.1.5 completion — Entry 20):** before signing off **5.1.5** Postgres syntax coverage, complete **Entry 20** end-to-end:

1. Extract **all** stored SQL that Pagoda executes against **PostgreSQL** from the Pagoda application database (not the Panto catalog `Pagoda` domain — see Entry **20** distinction).
2. Vendor the corpus under `parse/documents/pagoda-runtime-postgres-corpus/` with `README.md`, `REPORT.md`, and `TEST_FIXTURE_INDEX.md` mirroring the MAESTRO assessment layout.
3. Run **PSS parser compatibility assessment** (Minos `pss-compatibility-assessment` or equivalent: SCRIPT when multi-statement, per-statement SQL otherwise; root-cause labels + `export_workplan_package.js` or in-repo copy).
4. Merge **new** grammar/lexer blocker labels into **Entry 19** appendix (or open Entry sub-steps) with **Pagoda-runtime** provenance; implement or explicitly defer each label before closeout.
5. Re-run assessment on the **shipping** parser JAR and record pass-rate / first-blocker delta vs the initial 5.1.4 (or first-corpus) baseline in release notes.

Until step **3** has run at least once on a complete extract, do **not** claim full Postgres variability coverage for the Pagoda product line.

**Related artifacts:** Entry **19** (MAESTRO), Panto live extract `514 defect and enhancement requirements/` (**Snowflake** Pagoda domain only), [PostgreSQL / Snowflake dialect syntax — standard enhancement workflow](#postgresql--snowflake-dialect-syntax--standard-enhancement-workflow).

---

## Entry 2 — Datetime PostgreSQL symmetry (Slice E) and generator

**Status:** Not started — continues 5.1.4 Entry **1** after Snowflake slices **A–D** and Entry **25** story completion.

**Prerequisite:** Slice **A** lexer tokens (`DATE_BIN`, `AGE`, `MAKE_*`, `JUSTIFY_*`, clock timestamps) are already in the grammar from the 5.1.4 line.

**Historical matrices (Slices A–D):** [sql-grammar-5.1.4-workplan.md](./sql-grammar-5.1.4-workplan.md#entry-1--target-dialect-datetime-manipulation-and-dependency-affinity) (archive).

### Delivery slice status (transferred)

### Delivery slices

| Slice | Scope | Current status |
|-------|-------|----------------|
| **A — lexer baseline** | In one batch add or confirm dedicated late lexer entries for every bare built-in needed by Slices B–E: add/diff aliases, trunc/slice/day-boundary names, `DATE_BIN`, `AGE`, `MAKE_*`, `JUSTIFY_*`, and timestamp clock functions. Do not add lexer tokens for part aliases or extensible parts. Regenerate and provide sorted token substitutions; golden token-ID edits are user-only (2026-11-11 clarification supersedes earlier bulk-update approval). Run the full suite after the user's edits. No later slice may change lexer numbering without separate review. | **Complete** — 26 late tokens; user-applied golden migration; configured JDK 21 suite 2,643 passed |
| **B — add family + registries** | Shared part/signature registries; `datetime_function`; `DATEADD`, `TIMEADD`, `TIMESTAMPADD`; core AST/symbol-table/dialect tests; q5866 clean with `year` absent from dictionaries and lineage | **Complete (Slice B scope)** — scenario-65 boundary delivered with explicit matrix accounting below; retain cross-family endpoint/generator closure under F |
| **C — difference + truncation** | `DATEDIFF`, `TIMEDIFF`, `TIMESTAMPDIFF`, shared `DATE_TRUNC`, datetime `TRUNC`; preserve neutral numeric `TRUNC` | **Complete** — DF catalog closed (`DF-01..DF-96`) and TE deep-regression closure delivered/passing |
| **D — remaining Snowflake** | `TIME_SLICE`, `LAST_DAY`, `NEXT_DAY`, `PREVIOUS_DAY` | **Complete** — BS-C/BS-M/BS-R matrix fully mapped (`BS-C01..BS-C24`, `BS-M01..BS-M20`, `BS-R01..BS-R36`) with passing coverage and explicit traceability |
| **E — PostgreSQL symmetry** | `DATE_BIN`, `AGE`, `MAKE_*`, `JUSTIFY_*`, timestamp clock functions, named `MAKE_INTERVAL`, shared/target part-affinity tests | **Deferred (post-5.1.4 release)** — parked intentionally; lexer baselines and planning catalogs retained |
| **F — delivery closure** | Generator support for `datetime_function`, `pss-parse-docs` / release notes, bound-query + snippet corpus comparison, full regression; generator follow-up may remain under **Entry 10** only if explicitly deferred | **Complete except deferred parts** — consumer docs updated for delivered datetime families; datetime generator support deferred to **Entry 10**; Slice E handoff deferred post-release |

**Story minimum:** Slices **A–B** + regression tests. **Full Entry 1:** A+B+C+D+E+F.

### Family implementation plans (Slice E)

### Postgres difference/bin/age family plan (DATE_BIN, AGE)
- **Core functionality scenarios (PG-C01..PG-C18)**
  - DATE_BIN stride/source/origin slot ordering and lineage
  - AGE one-arg and two-arg forms with preserved arity semantics
  - Qualified/unqualified/formula inputs across all slots
  - Core placement and producer-consumer propagation
- **Malformed/failure scenarios (PG-M01..PG-M14)**
  - Ambiguous source/origin for DATE_BIN
  - AGE left/right ambiguity and hidden-export failures
  - Invalid-shape controls (arity/signature mismatch paths)
- **Section D — mandatory snippet substitution coverage (fold into PG-M/PG-R execution)**
  - Add snippet-endpoint tests for DATE_BIN and AGE with substitutions in each expression slot (`stride/source/origin` and AGE one/two-argument forms as applicable).
  - Verify substitution typing and normal column resolution/collection through snippet parsing with strict golden outputs.
  - Add snippet negative controls for signature misuse and ambiguity/visibility failures.
- **Complete regression scenarios (PG-R01..PG-R24)**
  - Substitution typing per slot, nested/sibling isolation
  - DML/set-op placement and mixed-source visibility proofs
  - UDF controls + statement reset
  - **Total planned: 56 (PG-01..PG-56)**
- **Build/test plan note:** implement in `SqlEventWalkerDatetimePostgresDiffBinAgeTests`; run targeted selectors for AGE vs DATE_BIN sub-batches.
- **Default dialect hook note:** register each Postgres-only grammar path in `SqlGrammarDialectRuleRegistry`, assert the Postgres warning at its source position in every diagnostic test, and include mixed-dialect fatal checks in regression coverage.

### MAKE constructor family plan (MAKE_DATE, MAKE_TIME, MAKE_TIMESTAMP, MAKE_TIMESTAMPTZ, MAKE_INTERVAL)
- **Core functionality scenarios (MK-C01..MK-C30)**
  - Ordered-field AST/lineage for 3-field, 6-field, 6+timezone variants
  - MAKE_INTERVAL positional and named forms with source-form retention
  - Field-by-field column/formula/substitution collection
  - Core placement, derived/CTE propagation, and basic DML wrappers
- **Malformed/failure scenarios (MK-M01..MK-M24)**
  - Field-local ambiguity/unqualified failures for each constructor shape
  - MAKE_INTERVAL component misuse/missing-field shape controls
  - Hidden-export visibility failures through derived/CTE chains
- **Section D — mandatory snippet substitution coverage (fold into MK-M/MK-R execution)**
  - Add snippet-endpoint tests for all MAKE* constructors, including named/positional MAKE_INTERVAL forms.
  - Require substitution-variable coverage for every field position that accepts predicand expressions; assert per-field typing and dictionary/symbol-table placement with exact goldens.
  - Include malformed snippet controls for component misuse and missing/invalid field shapes.
- **Complete regression scenarios (MK-R01..MK-R42)**
  - Full field matrix permutations, nested wrappers, set-op isolation
  - Multi-layer rename chains and substitution typing in each field family
  - UDF controls + statement reset
  - **Total planned: 96 (MK-01..MK-96)**
- **Build/test plan note:** implement in `SqlEventWalkerDatetimeMakeConstructorTests`; keep helper builders for repetitive field-matrix assertions local to this class.
- **Default dialect hook note:** wire constructor-specific dialect affinity through the default statement-dialect collector (rule/semantic registry as applicable), assert by-position warnings where emitted, and cover mixed-dialect fatal behavior.

### JUSTIFY family plan (JUSTIFY_INTERVAL, JUSTIFY_DAYS, JUSTIFY_HOURS)
- **Core functionality scenarios (JY-C01..JY-C14)**
  - One-argument interval-expression AST/lineage across all three invocations
  - Qualified/unqualified/formula/substitution value coverage
  - Core placement and producer-consumer propagation
- **Malformed/failure scenarios (JY-M01..JY-M10)**
  - Ambiguous/unqualified value failures
  - Hidden-export and missing-output visibility failures
  - Invocation routing controls (no part-diagnostic mislabeling)
- **Section D — mandatory snippet substitution coverage (fold into JY-M/JY-R execution)**
  - Add snippet-endpoint tests for JUSTIFY* invocations with substitutions in the interval-expression input.
  - Verify substitution typing and ordinary column resolution/collection behaviors in snippet contexts with strict goldens.
  - Include snippet negatives for ambiguity/visibility and routing-control diagnostics.
- **Complete regression scenarios (JY-R01..JY-R20)**
  - Nested/sibling isolation, DML/set-op placement, statement reset
  - UDF same-name controls and dialect-affinity checks
  - **Total planned: 44 (JY-01..JY-44)**
- **Build/test plan note:** implement in `SqlEventWalkerDatetimeJustifyTests`; use compact sibling coverage for JUSTIFY_DAYS/HOURS after full JUSTIFY_INTERVAL primaries.
- **Default dialect hook note:** treat JUSTIFY* as Postgres-only for default affinity registration, assert by-position Postgres warnings in parser-access tests, and include mixed-dialect fatal regression scenarios.

### Clock timestamp family plan (CLOCK_TIMESTAMP, STATEMENT_TIMESTAMP, TRANSACTION_TIMESTAMP, TIMEOFDAY)
- **Core functionality scenarios (CK-C01..CK-C14)**
  - Zero-argument AST construction and invocation identity per function
  - Independent alias outputs and no-input lineage invariants
  - Core placement in SELECT/ORDER/GROUP-compatible wrappers
- **Malformed/failure scenarios (CK-M01..CK-M10)**
  - Signature misuse / argument-introduction rejection paths
  - UDF same-name controls and function-routing protections
  - Mixed-affinity fatal checks where statement rules require
- **Section D — mandatory snippet substitution coverage (fold into CK-M/CK-R execution)**
  - Add snippet-endpoint tests proving zero-argument family behavior across snippet endpoints where invocation is legal, including SCRIPT reset behavior.
  - Assert that no argument-level substitution/column collection is introduced for these zero-arg functions, while surrounding query substitutions still type and resolve normally.
  - Include snippet negatives for illegal argument introduction and same-name UDF routing controls.
- **Complete regression scenarios (CK-R01..CK-R20)**
  - Derived/CTE propagation, DML/set-op placement where valid
  - Multi-statement reset and sibling isolation
  - CURRENT_TIMESTAMP neutral controls to prevent false family extension
  - **Total planned: 44 (CK-01..CK-44)**
- **Build/test plan note:** implement in `SqlEventWalkerDatetimeClockTimestampTests`; enforce explicit “no argument columns/substitutions” assertions in every core case.
- **Default dialect hook note:** keep zero-arg timestamp family on the standard statement-dialect hooks (Postgres warning by position for these forms; neutral controls for shared `CURRENT_TIMESTAMP`), plus mixed-dialect fatal checks in script/statement reset coverage.

**Generator:** implement `datetime_function` emission in **Entry 13** (formerly deferred from 5.1.4 Entry 10).

**MAESTRO fleet (Entry 19):** Slice **E** must include **named-argument** `MAKE_INTERVAL` (`months => n`, …) — 2 statements in the 2026-12-22 minos assessment ([REPORT.md](./maestro-minos-pss-514-assessment/REPORT.md) `NAMED_ARGUMENT`); neutralization chains tie this to `AGGREGATE_FILTER` in campus pre-scoring transforms.

**Workflow:** follow [PostgreSQL / Snowflake dialect syntax — standard enhancement workflow](#postgresql--snowflake-dialect-syntax--standard-enhancement-workflow) for every Slice **E** sub-family (AGE, DATE_BIN, MAKE_*, JUSTIFY_*, clock timestamps).

---

## Entry 3 — Snowflake aggregate signatures, qualifiers, ordering, and wildcards

**Former:** [sql-grammar-future-enhancements-workplan.md](./sql-grammar-future-enhancements-workplan.md) Entry **1**.

### Specification


**Status:** Confirmed parser omissions; implementation not started.

### Reported construction

Snowflake accepts:

```sql
LISTAGG(DISTINCT field_name, '|')
```

and accepts `AS agg_field` when the expression appears as a SELECT-list item.
The alias is not part of a `predicand_value` snippet and must be excluded when
that endpoint is called directly.

The 5.1.4 parser accepts `LISTAGG(DISTINCT field_name)` and
`LISTAGG(field_name, '|')`, but rejects the valid combined form at the delimiter
comma. The shared `aggregate_function` rule permits an optional set qualifier
followed by exactly one `value_expression`. Generic function routing can accept
multiple arguments when no qualifier is present, which hides the broader
signature gap.

### Confirmed affected Snowflake forms

The following valid families were replayed against the signed-off 5.1.4 parser
and rejected:

1. A qualifier plus multiple arguments:
   - `LISTAGG(DISTINCT field_name, '|')`
   - `COUNT(DISTINCT a, b)`
   - `HASH_AGG(DISTINCT a, b)`
   - `OBJECT_AGG(DISTINCT key_value, object_value)`
2. A qualified aggregate followed by an aggregate/window clause:
   - `ARRAY_AGG(DISTINCT a) WITHIN GROUP (ORDER BY a)`
   - `LISTAGG(DISTINCT a) WITHIN GROUP (ORDER BY a)`
   - `COUNT(DISTINCT a) OVER (PARTITION BY b)`
   - `SUM(DISTINCT a) OVER (PARTITION BY b)`
3. Wildcard aggregate forms:
   - `HASH_AGG(*)`
   - `HLL_ACCUMULATE(*)`
   - `COUNT(* ILIKE 'a%')`
   - corresponding supported `EXCLUDE` forms

Controls confirmed that `COUNT(t.*)` and multiargument calls without
`DISTINCT` parse successfully. Snowflake-specific semantic restrictions still
apply; for example, `DISTINCT` and `WITHIN GROUP` expressions must agree where
Snowflake requires that correspondence, and some ordered window forms disallow
`DISTINCT`.

Official signature references:

- [LISTAGG](https://docs.snowflake.com/en/sql-reference/functions/listagg)
- [COUNT](https://docs.snowflake.com/en/sql-reference/functions/count)
- [HASH_AGG](https://docs.snowflake.com/en/sql-reference/functions/hash_agg)
- [ARRAY_AGG](https://docs.snowflake.com/en/sql-reference/functions/array_agg)
- [OBJECT_AGG](https://docs.snowflake.com/en/sql-reference/functions/object_agg)
- [SUM](https://docs.snowflake.com/en/sql-reference/functions/sum)
- [HLL_ACCUMULATE](https://docs.snowflake.com/en/sql-reference/functions/hll_accumulate)

### Implementation boundary

Do not solve this by allowing every aggregate name to accept every qualifier,
argument count, wildcard, `WITHIN GROUP`, and `OVER` combination. Define
function-family or function-specific signatures that admit documented Snowflake
forms without broadening unrelated aggregates. Reconcile the current
`aggregate_function`, `window_function`, and `ordered_aggregate_call` routes so
the same valid call does not acquire different AST shapes merely because an
optional clause is present.

Before implementation, inventory the documented signatures for every aggregate
currently listed in `set_function_type`, classify which names are true
aggregates versus window/table/general functions, and agree on the bounded
release slice. Lexer additions are not expected.

### Acceptance and regression evidence

1. Add focused positive cases for every approved signature at both the
   `predicand_value` endpoint and in complete SELECT statements where
   applicable.
2. Keep aliases in SELECT-list tests and outside direct predicand snippets.
3. Assert full golden strings for all extractor object-method outputs, including
   AST, interface, substitution map, table dictionary, query dictionary, and
   symbol table.
4. Assert ordered-aggregate and window lineage buckets, including
   `within_group_ordered_by` and `window_partition_by`, rather than proving only
   syntax acceptance.
5. Add negative controls for invalid argument counts and invalid combinations.
   Assert diagnostics by position and include enough diagnostic text for a
   developer to understand the failure without rerunning the test.
6. Run focused aggregate/window tests, then the default parser result-accuracy
   suite. Treat SQL generation parity as separate scope unless it is explicitly
   included in the approved implementation slice.

**MAESTRO fleet (Entry 19) — extend approved Snowflake/Postgres aggregate slice:**

| Construct | Fleet signal (5.1.4) | Notes |
|-----------|---------------------|--------|
| `string_agg(DISTINCT …)` | `AGGREGATE_DISTINCT` — 4 stmts, 3 sole blockers | Postgres; same signature gap as Snowflake `LISTAGG(DISTINCT …, delim)` |
| `listagg(…) WITHIN GROUP (ORDER BY …)` | `WITHIN_GROUP_LISTAGG` — 3 stmts, 3 sole blockers | analytics_load_monitoring Snowflake DML |
| `array_agg(x ORDER BY y)` (ordered aggregate) | `AGGREGATE_ORDER_BY` — 8 stmts involved | Postgres; overlap Snowflake `ARRAY_AGG` / `LISTAGG` ordered forms |
| `… FILTER (WHERE …)` on aggregates | `AGGREGATE_FILTER` — 6 stmts | Postgres; register Postgres affinity |
| `string_agg(x, ';') OVER (…)` | `STRING_AGG_AS_WINDOW` — 1 stmt residual | Ordered/window aggregate routing |

Add focused regressions per [TEST_FIXTURE_INDEX.md](./maestro-minos-pss-514-assessment/TEST_FIXTURE_INDEX.md) (`SqlEventWalkerMaestroFleetAggregateSignaturesV0Test`); neutralization chains remain in the zip export.


---

## Entry 4 — Snowflake PIVOT static selector values and aliases

**Former:** future-enhancements Entry **2**. Coordinate tuple tests with **Entry 5**.

### Specification


**Status:** Confirmed parser omission; implementation not started.

### Reported construction

Snowflake accepts this PIVOT as a relational modifier following a source:

```sql
source_table
PIVOT (MAX(result_group) FOR rule_key IN (1,2,3,4,5,6))
```

`MAX(result_group)` and `FOR rule_key` are already within the supported PIVOT
shape. The 5.1.4 parser fails at the first `1` because `pivot_in_literal`
accepts only `Character_String_Literal` or `identifier`; an unquoted numeric
token is neither. Quoting the numbers would change their SQL type and is not an
equivalent remediation for a numeric `rule_key`.

This clause is not a predicand or standalone query. In complete SQL it follows
a table or subquery in `FROM`; as a stored substitution it belongs to the tuple
endpoint when the source and modifier are stored together.

### Broader affected family

At minimum, the defect applies to every static PIVOT selector list containing
unquoted numeric values. The implementation inventory must cover:

- integers: `IN (1, 2, 3)`;
- signed values: `IN (-1, 0, 1)`;
- decimal and exponent forms where Snowflake accepts them;
- numeric values with output aliases:
  `IN (1 AS rule_1, 2 AS rule_2)`;
- mixed valid static literal types, if Snowflake permits them for the selected
  pivot column type; and
- value aliases without `AS`, because Snowflake documents
  `pivot_value [ [ AS ] alias ]` while the current `pivot_in_prefix` rule
  requires `AS`.

The inventory must distinguish static selector constants from `ANY` and
single-column uncorrelated subquery forms, which already have dedicated grammar
branches. It must also distinguish this input-value defect from the completed
5.1.4 work for quoted, unaliased PIVOT output identifiers.

Official reference:
[Snowflake PIVOT](https://docs.snowflake.com/en/sql-reference/constructs/pivot).

### Implementation boundary

Introduce a bounded PIVOT selector-value rule covering documented Snowflake
static constants and optional aliases. Do not substitute unrestricted
`value_expression`: static PIVOT lists must not accidentally admit source-column
references, correlated expressions, or arbitrary functions.

Preserve the existing `pivot_literal` AST contract and its exact SQL value text.
Define and test how each newly accepted value maps to Snowflake-generated output
column names, aliases, `derivation.source_columns`, and location references.
Reuse the established relational-modifier resolution policy rather than
creating a second output-name algorithm.

### Acceptance and regression evidence

1. Add complete-query cases using a physical table and a subquery source.
2. Add tuple-endpoint cases coordinated with Entry 3.
3. Cover each approved literal family, with and without explicit aliases.
4. Retain `IN ('text')`, identifier-form, `ANY [ORDER BY ...]`, and subquery
   controls.
5. Assert full extractor output goldens and positioned, readable diagnostics for
   invalid selector expressions.
6. Verify derived output resolution in SELECT, JOIN, WHERE, GROUP BY, HAVING,
   QUALIFY, and ORDER BY where applicable.


---

## Entry 5 — Tuple endpoint parity for one source plus relational modifier

**Former:** future-enhancements Entry **3**. Depends on **Entry 4** for numeric PIVOT selectors.

### Specification


**Status:** Partially supported; endpoint audit and bounded expansion not
started.

### Current boundary

The current tuple endpoint is:

```antlr
tuple_primary
  : table_source_primary table_relational_modifier?
  ;
```

It therefore already models a single table, variable, Jinja source, table
function, VALUES source, or subquery followed by one optional PIVOT or UNPIVOT.
Consequently, this reported shape should be accepted after Entry 2 adds numeric
PIVOT selectors:

```sql
source_table
PIVOT (MAX(result_group) FOR rule_key IN (1,2,3,4,5,6))
```

Do not record that example as proof that the tuple endpoint lacks relational
modifiers; its present failure is inside the PIVOT selector list.

### Expansion objective

Make the tuple endpoint reliably accept a complete single `FROM` source arm,
including the source/modifier aliases that full-query `table_primary` supports.
Inventory and, where valid, cover at least:

```sql
source_table src
PIVOT (MAX(result_group) FOR rule_key IN (1 AS rule_1)) p
```

```sql
(SELECT id, rule_key, result_group FROM source_table) src
PIVOT (MAX(result_group) FOR rule_key IN (1 AS rule_1)) p
```

```sql
source_table src
UNPIVOT (result_group FOR rule_key IN (rule_1, rule_2)) u
```

and aliased table-function, VALUES, variable, and Jinja-backed source arms where
those aliases are legal in full `FROM` syntax.

Prefer parity through a shared bounded source-arm rule rather than independently
growing `tuple_primary` and `table_primary`. Preserve the `TUPLE` AST root and
tuple substitution typing.

### Explicit non-goals pending owner approval

Do not automatically widen the tuple endpoint to consume comma-separated source
lists, JOIN chains, leading join operators, or trailing join-extension
substitutions. Those shapes can change scope, sibling visibility, and
substitution type and may belong to QUERY or JOIN_EXTENSION endpoints. Record
any such requested form separately with its consumer use case before changing
the boundary.

### Acceptance and regression evidence

1. First prove existing table/subquery plus PIVOT/UNPIVOT behavior with supported
   string selectors, then enable Entry 2 numeric forms.
2. Test aliases before and after the modifier independently.
3. Cover physical tables, subqueries, table functions, VALUES, tuple
   substitutions, and Jinja sources as applicable.
4. Assert full golden strings for AST, interface, substitution map,
   dictionaries, and symbol table.
5. Assert modifier-derived output lineage and source/alias visibility, including
   absence of leakage into sibling query scopes.
6. Keep negative controls for JOIN/comma-list text and assert positioned,
   readable diagnostics until those forms receive an explicit endpoint decision.
7. Run focused endpoint and PIVOT/UNPIVOT tests, followed by the default parser
   result-accuracy suite.


---

## Entry 6 — Snowflake string-literal escapes and regex-bearing functions

**Former:** future-enhancements Entry **4**. Follow lexer token-ID policy if dollar-quoting is included.

### Specification


**Status:** Confirmed lexer omission in both 5.1.3 and 5.1.4; implementation not
started.

**MAESTRO fleet (Entry 19):** `STRING_LITERAL_BACKSLASH` — 8 statements (regex / path literals, e.g. `insert_into_aps_eabcourselkp.sql`); confirm fix covers Postgres ETL scripts, not only Snowflake `REGEXP_*` call sites. **Postgres `E'…'` escape strings** (`E_ESCAPE_STRING`, 7 stmts) are a separate lexer/grammar surface — implement as part of this entry or as **Entry 19.2** with shared backslash policy documentation in `sql-grammar-extensions-since-2026-01-01.md`.

### Reported construction

The actual source contains backslashes before the braces:

```sql
TRIM(REPLACE(
REGEXP_REPLACE(tpc_fc.campaign, '[A-Za-z]+=\{[^}]*\}', ''),
';',
''
))
```

The unescaped rendering previously replayed,
`'[A-Za-z]+={[^}]*}'`, is not byte-equivalent and parses successfully. Markdown
or another display layer can hide that distinction when backslashes are treated
as formatting escapes.

The exact escaped text fails at the opening quote of the regex literal:

```text
FATAL: Line 2:36 - unexpected input: ''' in rule predicand_primary
```

The nested `TRIM`, `REPLACE`, and `REGEXP_REPLACE` signatures are not the cause.
The lexer cannot form one `Character_String_Literal` token for the regex.

### Lexer cause and affected family

The current token rule excludes every raw backslash and admits it only through
`ESC_SEQ`:

```antlr
Character_String_Literal
  : QUOTE ( ESC_SEQ | DOUBLE_QUOTE_ESCAPE | ~('\\'|'\'') )* QUOTE
  ;

ESC_SEQ
  : '\\' ('b'|'t'|'n'|'f'|'r'|'"'|'\''|'\\')
  | UNICODE_ESC
  | OCTAL_ESC
  ;
```

Consequently, a single-quoted string fails to tokenize when it contains an
unrecognized backslash sequence. The defect is not regex-function-specific; it
affects any SQL string literal containing forms such as `\{`, `\}`, `\d`, `\s`,
`\w`, `\[`, `\]`, `\(`, `\)`, `\.`, `\+`, `\*`, `\?`, `\|`, `\$`, or `\^`.
It can affect regex patterns, replacement backreferences, Windows-like paths,
application text, LIKE/ILIKE escape text, JSON/path strings, DDL bodies, and
every grammar location that consumes `Character_String_Literal`.

The rule also lacks Snowflake's documented hexadecimal `\xhh` string escape.
Snowflake dollar-quoted strings (`$$...$$`), which preserve regex backslashes
without single-quote escaping, are a second unsupported literal form rather than
a workaround currently available to PSS consumers.

Snowflake's semantics must be represented accurately:

- supported single-quoted escape sequences produce their documented character;
- `\\` produces one backslash, so a single-quoted regex that must receive `\d`
  is authored as `'\\d'`;
- Snowflake ignores the backslash in an unrecognized sequence such as `'\z'`,
  while the current lexer rejects the entire literal; and
- dollar-quoted content is interpreted literally.

Official references:

- [Snowflake string constants and escapes](https://docs.snowflake.com/en/sql-reference/data-types-text#string-constants)
- [Snowflake regular-expression string constants](https://docs.snowflake.com/en/sql-reference/functions-regexp)
- [REGEXP_REPLACE](https://docs.snowflake.com/en/sql-reference/functions/regexp_replace)

### Current query workarounds

For the reported pattern, forms that pass the existing parser include:

```sql
'[A-Za-z]+=\\{[^}]*\\}'
```

which gives Snowflake's regex engine literal backslashes before the braces;

```sql
'[A-Za-z]+=[{][^}]*[}]'
```

which avoids backslashes by using character classes; or the unescaped form when
its regex semantics are appropriate. Dollar quoting is valid Snowflake but is
not accepted by the current parser.

### Cross-context test-gate examples

The gate must prove that the fix belongs to the common literal surface rather
than only to `REGEXP_REPLACE`. Preserve the authored token text while testing
Snowflake's decoded meaning separately.

Plain literals and documented escape categories:

```sql
SELECT '\z' AS unknown_escape,
       '\x41' AS hexadecimal_escape,
       '\u26c4' AS unicode_escape,
       '\101' AS octal_escape,
       '\\' AS one_backslash
```

`\z` is a valid Snowflake string whose unrecognized backslash is ignored;
`\x41`, `\u26c4`, and `\101` exercise documented hexadecimal, Unicode, and
octal categories. Existing supported forms are controls, not new behavior.

Regex functions and predicates:

```sql
REGEXP_REPLACE(message, '\{[^}]*\}', '')
REGEXP_REPLACE(message, '\\{[^}]*\\}', '')
REGEXP_LIKE(code, '\\d{4}')
code RLIKE $$\d{4}$$
```

These distinguish an accepted unrecognized single-backslash sequence, an
escaped backslash delivered to the regex engine, and a dollar-quoted pattern.

LIKE/ILIKE escape handling:

```sql
name LIKE '%\\_%' ESCAPE '\\'
name ILIKE '%\\%%' ESCAPE '\\'
```

Generic and user-defined function arguments:

```sql
CONCAT('prefix', '\z', suffix)
custom_clean(value, '\{', '\\}')
```

VALUES, predicates, and DML:

```sql
VALUES ('\z'), ('\x41'), ('\\d')
SELECT * FROM events WHERE payload = '\z'
INSERT INTO events(payload) VALUES ('\z')
UPDATE events SET payload = '\x41' WHERE id = 1
```

Path-like and structured text must use the same token rule:

```sql
SELECT 'C:\\data\\raw\\file.txt'
SELECT PARSE_JSON('{"path":"C:\\\\data\\\\raw"}')
SELECT $$C:\data\raw\file.txt$$
```

Add negative controls for an unterminated quoted literal, a terminal backslash
that escapes or prevents the closing delimiter, malformed fixed-width
hexadecimal/Unicode escapes where Snowflake rejects them, and unterminated
dollar quoting. Diagnostics must identify the literal boundary rather than
misreporting the surrounding function or predicand.

### Implementation boundary

Separate lexical acceptance, Snowflake string decoding semantics, AST
preservation, and SQL generation:

Do not introduce a regex-function-specific string token. The lexer must form
string tokens before the parser determines whether a literal is an argument to
`REGEXP_REPLACE`, a REGEXP/RLIKE predicate, a generic or user-defined function,
or an unrelated SQL construct. Context-sensitive lexer handling would be
brittle and would leave the same Snowflake literal invalid elsewhere. Extend
the general string-literal surface and leave regular-expression interpretation
to Snowflake.

1. Define the complete supported single-quoted escape inventory, including
   hexadecimal forms and Snowflake's behavior for otherwise unrecognized
   backslash sequences.
2. Decide whether the AST continues preserving authored literal text or adds
   explicit decoded metadata; do not silently change existing literal goldens
   or generator behavior.
3. Add dollar-quoted string constants as a separately reviewable slice because
   a new lexer token triggers token-ID renumbering and the required complete
   manual golden worklist.
4. Do not validate regular-expression syntax or matching behavior in the SQL
   lexer. The same literal rules must work outside regex functions.

### Acceptance and regression evidence

1. Add direct literal and predicand endpoint cases for every documented escape
   category, representative unrecognized sequences, doubled quotes, empty
   strings, adjacent backslashes, and malformed terminal escapes.
2. Cover `TRIM`, `REPLACE`, `REGEXP_REPLACE` two-through-six-argument forms,
   REGEXP/RLIKE predicates, LIKE/ILIKE with ESCAPE, and non-regex string
   contexts.
3. Cover nested functions, multiline formatting, qualified columns,
   substitutions, transport decoding, and syntax normalization.
4. If dollar quoting is included, cover regex patterns, replacement
   backreferences, multiline text, embedded quotes, and dollar characters,
   including explicit delimiter-boundary controls.
5. Assert complete extractor output goldens and positioned, readable
   diagnostics for malformed literals.
6. Verify authored/decoded/generated text independently so parser acceptance
   does not introduce double escaping or dropped backslashes.
7. Run focused lexer, literal, string-function, endpoint, and transport tests,
   then the default parser result-accuracy suite.

---

## Entry 7 — `LATERAL_FLATTEN` compatibility

**Status:** Not started — deferred beyond 5.1.4 Entry **4** array sign-off.

**Goal:** Accept Snowflake `LATERAL FLATTEN(...)` / underscored `LATERAL_FLATTEN` compatibility shapes documented in the 5.1.4 Entry **4** Slice D checkpoints without breaking existing generic `LATERAL` modifier support.

**Acceptance:** Focused table-function / modifier tests; default accuracy suite; lexer-ID worklist if new keywords are required.

**Detail (historical):** [sql-grammar-5.1.4-workplan.md](./sql-grammar-5.1.4-workplan.md) Entry **4** Slice D (`T028`, `LATERAL_FLATTEN` deferred).

---

## Entry 8 — Simple Jinja / dbt substitutions

**Status:** Not started — **not** a Jinja interpreter (**Entry 6**).

| Sub | Work | Status |
|-----|------|--------|
| **5.1** | Tuple/table `{{ source() }}` / `{{ ref() }}` quote and spacing variants | Not started |
| **5.2** | Predicand/column Jinja in non-table positions | Not started |
| **5.3** | File-prefix Jinja: skip/collect as unexamined comments (bracket-matched) | Not started |
| **5.4** | **2.5 closure** — Jinja-authored DNC rollup (§2.5 starter in git) without `PARSE_TIMEOUT` | Not started (needs **5.1**) |

**Platform constraints:** [panto-variable-inheritance-using-bundles.md](./panto-variable-inheritance-using-bundles.md)

**Detail:** git — former `parser-defects-enhancements-workplan.md` Phase 6.

---

**Former:** 5.1.4 Entry **5**.

---

## Entry 9 — Deep Jinja / SCRIPT prefix *(optional)*

**Status:** Not started — **do not start until Entry 5 accepted** unless product requires compile-time shape change.

| Sub | Work |
|-----|------|
| **6.1** | Parse Entry **5.3** prefix bucket under SCRIPT endpoint (`config`, `set`, `snapshot`, …) |

Further 7.x (`{% if %}`, macros, filters, dbt_utils) — add when phase activated.

**Spec:** [panto-language-enhancements-grammar-safe-dynamic-expansion-2.md](./panto-language-enhancements-grammar-safe-dynamic-expansion-2.md) (overlaps strategic intent with **Entry 8**).

**Detail:** git — former `parser-defects-enhancements-workplan.md` Phase 7.

---

**Former:** 5.1.4 Entry **6**.

---

## Entry 10 — Panto variable types × parser endpoints (tests)

**Status:** Bounded final 5.1.4 test slice complete (2026-12-08); broader
endpoint/type matrix deferred. This is engineering coverage, not new grammar.

**Theme:** Seven substitution `type=` values × sixteen parse endpoints — fill golden gaps.

**8.1 endpoint gaps (summary):**

| Endpoint | Gap |
|----------|-----|
| `INSERT` | Closed — SQL/INSERT endpoint parity has complete extractor goldens, including a minimal query variable |
| `DELETE` | Closed — complete extractor goldens plus positioned Snowflake diagnostic |
| `SCRIPT` | Closed — per-statement substitution and array-output goldens |
| `DDL` | Subs in DDL templates — only if product needs |
| `VALUES` | Closed for 5.1.4 — a direct variable cell reports positioned fatal `VALUES_CELL_VARIABLE_UNSUPPORTED`; variables nested in supported cell expressions retain their established predicand behavior |
| `LITERAL` | N/A (document only) |

**8.2 bounded dispositions:** existing `EXISTS <var>` tuple behavior, minimal
`INSERT … <queryVar>` query typing, and direct `VALUES`-cell variable rejection
are covered with complete goldens and exact diagnostics. Jinja predicands remain
deferred to **Entry 5.2**.

**Completion evidence:** focused VALUES/array-expression regressions: 1,088
passed; default accuracy gate (`mvn -pl parse -Pisolated-build test`): 5,496
tests, 0 failures, 0 errors, 62 skipped. All selected positive cases assert full
extractor outputs; diagnostics assert code, severity, position, source token,
and readable message text.

**Deferred:** exhaustive seven-type × sixteen-endpoint enumeration and
traceability accounting, DDL substitution templates, Jinja predicands, and any
new grammar or product behavior discovered while adding the selected tests.

**References:** `SQLParserEndPoints.java`, `SqlEventWalkerNonSqlEndpointParserTests`, `SqlASTWalkerHelper.resolveSubstitutionValueTypeFromContext`.

**Detail:** git — former `parser-defects-enhancements-workplan.md` Phase 8.

---

**Former:** 5.1.4 Entry **7** (deferred matrix beyond bounded 5.1.4 slice).

---

## Entry 11 — Panto cardinality & grammar-safe dynamic AST expansion

**Status:** Deferred beyond 5.1.4 — exploratory design only; not part of final
`Fall-2026-Extensions` implementation.

**Do not duplicate spec.** Authoritative design: [panto-language-enhancements-grammar-safe-dynamic-expansion-2.md](./panto-language-enhancements-grammar-safe-dynamic-expansion-2.md) (delivery sequence 9.1–9.5 in that doc).

**Platform:** [panto-variable-inheritance-using-bundles.md](./panto-variable-inheritance-using-bundles.md) — parser/walker changes must preserve bundle/substitution semantics.

**Detail:** git — former `parser-defects-enhancements-workplan.md` Phase 9.

---

**Former:** 5.1.4 Entry **8**.

---

## Entry 12 — DDL structured options parsing

**Status:** Not started (product-triggered)  
**Prerequisite:** Phase 20 DDL walker hygiene ✅ (walked `subMap`, not ctx scrape)

**Goal:** Promote high-value clauses from opaque `generic_ddl_options` blobs to typed AST flags (`if_not_exists`, `or_replace`, …); keep unmodeled tails opaque.

**MAESTRO fleet (Entry 19) — v1 clause demand from minos + analytics_load_monitoring:**

| Construct | First-blocker stmts | Entry 12 / 19 note |
|-----------|--------------------:|--------------------|
| `CREATE INDEX` (`IF NOT EXISTS`, `UNIQUE`, `USING`, partial `WHERE`) | 102 | Extend Postgres DDL index productions beyond minimal `CREATE INDEX`; walker may stay lineage-light |
| `CREATE OR REPLACE TABLE` / `TASK` (Snowflake) | 60 | Add Snowflake `OR REPLACE` to promoted DDL options (**9.D2**) |
| `CREATE TEMP/TEMPORARY TABLE` | 22 (22 sole) | Postgres temp-table DDL variant |
| `TRUNCATE … RESTART IDENTITY` | 322 (322 sole) | Postgres `TRUNCATE` option — **Entry 19.1**, not only opaque tail |

| Phase | Work |
|-------|------|
| **9.D0** | Product trigger + v1 clause list (`IF NOT EXISTS`, `IF EXISTS`, `OR REPLACE`, …) |
| **9.D1** | Grammar inventory |
| **9.D2** | Grammar + walker for v1 |
| **9.D3** | `SqlEventWalkerScriptsAndDDLTests` structure proofs |
| **9.D4** | Generator round-trip *(optional)* → **Entry 10** |
| **9.D5** | Expand by demand |

**Tests (proposed):** `createTableIfNotExistsParsedOptionsTest`, `createViewOrReplaceParsedOptionsTest`, `dropTableIfExistsParsedOptionsTest`, `createTableUnmodeledOptionsRemainOpaqueTest`.

**Detail:** git — former `ddl-structured-options-parsing-workplan.md`.

---

**Former:** 5.1.4 Entry **9**.

---

## Entry 13 — SQL statement generator completion

**Status:** Milestone ✅ (~51 round-trips); **expansion not started**

**Code:** `generators/SQLStatementGenerator.java`, `AbstractSQLASTGenerator.java`  
**Tests:** `generators/SQLStatementGeneratorTest`

**Architecture:** Walker mumble-key AST → generator `emit*` / `on*`; unhandled shapes → `Unexpected node`.

| Area | Milestone status |
|------|------------------|
| INSERT / UPDATE / DELETE / TRUNCATE | ✅ |
| SELECT core + WITH / VALUES / SCRIPT | ✅ / 🟡 |
| Opaque DDL CREATE/ALTER/DROP | ✅ |
| PIVOT / UNPIVOT exercised shapes | ✅ |
| Set ops INTERSECT/EXCEPT depth | 🟡 |
| Table functions matrix | 🟡 |
| CASE / IN / LIKE ANY / windows / Jinja map | 🔴 |
| Endpoint trees (predicand, condition, …) | 🔴 stubs |

**Phases (summary):** **0** inventory + round-trip contract + gate profile; **1** leaves/literals; **2** expressions; **3** predicates; **4** functions; **5** FROM/joins; **6** modifiers; **7** windows; **8–11** statements/DML/DDL/script. Work bottom-up when extending.

**Related:** Entry **9.D4** for typed DDL flags; Entry **1.D** for new datetime AST nodes.

**Datetime deferral note (2026-11-16):** `datetime_function` generator support
for the newly delivered Entry 1 Snowflake datetime families is intentionally
deferred here (Entry 10) per release-scoping decision.

**Inventory (auto):** `parse/tools/sql_generator_phase0_inventory.py` → `parse/documents/coverage/sql_generator_phase0_inventory.md` (regenerate after grammar/generator changes).

---

**Former:** 5.1.4 Entry **10**.

---

## Entry 14 — Scope-aware join extension deferral (enhancement)

**Status:** Not started — follows **Entry 14**; requires a rework of walker diagnostic capture  
**Kind:** Enhancement

**Release scope:** **Entirely deferred beyond 5.1.4**, including the previously
selected C1 same-scope join-extension visibility characterization, C2
non-lateral derived/out-of-scope CTE non-visibility characterization, and C3
sibling set-operation isolation characterization. Neither those tests nor the
broader diagnostic-subsystem rework is a 5.1.4 release prerequisite. Entry 14's
documented accepted release behavior remains unchanged.

**Goal:** Defer a missing-table/column diagnostic to a join extension only when that join extension could actually make the reference valid, and attribute each deferred reference to the specific join extension variable(s) that could satisfy it.

**Visibility rules to implement.** A join extension attached to query scope *Q* (`FROM … <ext>` of *Q*) adds table aliases, and through them columns, that are visible to:

- *Q*'s own SELECT list, `WHERE`, `GROUP BY`, `HAVING`, `QUALIFY`, `ORDER BY`, window clauses, and `ON` conditions of joins inside the extension;
- correlated references inside subqueries nested in those clauses (scalar, `EXISTS`, `IN`, quantified, lateral), at any depth, unless an intermediate scope shadows the alias.

It is **not** visible to:

- non-lateral derived tables in *Q*'s `FROM` list, or CTE bodies defined outside *Q* (including a CTE whose body references its own name, as in q3852);
- sibling set-operation branches;
- enclosing (outer) queries. Aliases never flow outward; only *Q*'s output interface does.

**Output propagation (the "queries that reference their outputs" case).** If *Q* projects a wildcard (`*` or `alias.*`) over a source set that includes a join extension, *Q*'s output interface is *open*: the snippet may add output columns. A consumer of *Q*, such as an outer query reading `agg.col`, a CTE reference, or a set-operation peer, should then also defer `QUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIAS` / `UNQUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIASES` against that alias to the originating join extension, instead of treating them as fatal. Explicit (non-wildcard) projections close the interface, and those diagnostics stay fatal.

**Why it needs a diagnostic-subsystem rework.** Today diagnostics are appended to one flat walker list as they are discovered. Some are merged across scopes (`globalQualifiedUnresolvedLocations`, merged-location messages) and de-duplicated by key (`emittedQualifiedSourceNotFoundKeys`), so after the walk a diagnostic can no longer be tied reliably to the scope that raised it or to the scopes that could satisfy it. The precise variant needs:

1. **Scope-attached diagnostics.** Each unresolved reference is recorded against the `def_queryN` scope that owns it (scope path plus reference position), not only in the flat list.
2. **Pending, not emitted.** Unresolved qualified references are held as pending on their scope. At each scope exit they are either resolved, propagated to the enclosing scope that is visible to them (for correlation), or finalised.
3. **Join extension ownership.** Each scope records the join extension variables attached to its own `FROM`. A pending reference reaching a scope that owns a join extension, without being shadowed on the way, is deferred to that variable. A reference that leaves every visible scope without meeting one becomes fatal.
4. **Open-interface taint.** A scope that projects a wildcard over a join-extension source marks its published interface as open, tagged with the originating variable(s). Consumers check the taint before raising `QUALIFIED_COLUMN_NOT_FOUND_IN_QUERY_ALIAS`-type diagnostics.
5. **Per-variable warnings.** `JOIN_EXTENSION_REQUIRED` lists only the references deferred to that variable. A variable with none produces no warning.
6. **De-duplication and merged locations** move to finalisation time, so per-scope attribution survives.

**Acceptance (beyond Entry 14):**

- q3201 shape (alias used inside a derived table whose own `FROM` carries the join extension) is still deferred.
- A missing alias in a CTE or derived table with no join extension stays fatal, even when another scope in the same query has one.
- Two join extensions in different scopes produce disjoint reference lists.
- An outer reference to `agg.col` is deferred only when `agg` projects a wildcard over a join-extension source.
- Entry 14 corpus results: no previously deferred valid template becomes fatal.

**Out of scope:** Inspecting candidate snippet text to decide whether it actually declares the alias. The bound query and the snippet are parsed independently, and the binding is resolved by Panto bundles at generation time.

---

**Former:** 5.1.4 Entry **15**.

---

## Entry 15 — Bounded IN-list merge caller audit

**Status:** Not started — hardening follow-up after closed 5.1.4 Entry **24** fix.

**Former:** 5.1.4 Entry **24** § *Bounded caller audit*.

### Bounded caller audit and related regression guards

**Yes, a targeted audit is worthwhile.** The defect is in walker symbol-table
frame handling, not grammar recognition. Start from merge/pop implementations
and their callers, then map those callers to grammar productions for realistic
SQL regressions. Do not search every grammar rule or rerun the completed
IN-list investigation before implementing.

The source search performed while updating this proposal found two direct
implementation callers of `popSymbolTablePutAll`:

| Merge path | Callers / contexts to assess | Classification |
|------------|-----------------------------|----------------|
| `popPredicateFrameSymbolTableMerge` | IN values, EXISTS values, predicand subqueries, quantified comparisons | IN ordinary-list overwrite confirmed; other contexts are audit candidates or isolation controls, not confirmed defects |
| `popFrameAndMergeIntoParent` | Passthrough `exitIntersected_query`, passthrough `exitUnionized_query`, and insert-source primary exit after source finalization | Audit candidates; no additional defect or runtime failure established |

Relevant productions in
[SQLSelectParser.g4](../src/main/antlr4/sql/SQLSelectParser.g4) include
`in_predicate_value`, `exists_predicate_value`, `predicand_subquery`,
`quantified_comparison_predicate`, `intersected_query`, and `unionized_query`.
Passthrough union/intersection grammar frames can occur even without an actual
set operator. Inspect their existing finalization and scope ownership rather
than assuming every such frame contains transferable unresolved references.

For each distinct path, record:

1. Whether the exit merges, publishes, or discards the frame, and where
   unresolved entries are consumed, resolved, partitioned, or retained.
2. Whether both parent and child can contain eligible unresolved entries at
   merge time; whether overlapping column names refer to distinct SQL sites.
3. Whether the shared contract protects the path, or the caller intentionally
   preserves local entries under a named scope instead.
4. The existing observable regression that covers it, or a small new SQL
   regression needed to demonstrate accumulation or isolation.

Inspect any other raw symbol-table `putAll`/`put` near these frame boundaries
only to establish whether it can replace an accumulation bucket. Do not treat
AST assembly `putAll`, intentional scope publication, or resolved-bucket
replacement as this defect solely because the operation has the same name.
Keep the audit limited to reference loss and scope safety coupled to Entry 24;
record unrelated findings separately instead of silently expanding the fix.

Add a few representative regressions for distinct uncovered behaviors, not
a matrix of every grammar production. In particular, require preservation of
parent-only references, child-only references, and repeated-name occurrence
tokens. Include an IN in a later WHEN with no AND/OR between the lists, ordinary
comparison references before an IN, and nested expression/frame controls.
These are proposed regression cases; their exact SQL shapes have not yet been
replayed. Actual IN/EXISTS/scalar/quantified subqueries and set-operation sibling
boundaries are negative isolation controls, not permission to merge their
local references into the enclosing query.

### Future-agent prevention guard — deliver with the fix

Document the invariant in three complementary places:

- Add a mandatory frame-edit review rule under parser implementation rules in
  [AGENTS.md](../../AGENTS.md), and reference the same rule from
  [.github/copilot-instructions.md](../../.github/copilot-instructions.md).
  If a dedicated rule is useful, place it in `.cursor/rules/` and link it from
  both entry points; do not rely only on editor-specific automatic loading.
- Put the precise merge contract in the Javadoc beside
  `SqlASTWalkerHelper.popSymbolTablePutAll`, with caller obligations for
  filtering child-scope references and preserving token payloads.
- Enforce the contract with persistent SQL/extractor regression tests.
  Documentation alone cannot prevent a future implementation from silently
  reintroducing replacement.

Proposed mandatory review wording:

> Before changing symbol-table frame push/pop or merging, classify the exit as
> merge, publish, or discard. Merge operations must preserve accumulated
> unresolved references and all distinct occurrence tokens. Never let a shallow
> `putAll` replace an existing accumulation bucket. Establish parent eligibility
> before merging child references; preserve query and sibling-scope boundaries.
> Do not apply blanket deep merging to unrelated buckets. Validate both reference
> accumulation and scope isolation through observable SQL regression outputs.

The frame-edit rule is now in AGENTS.md and referenced from the Copilot
instructions; the shallow merge helper documents its caller obligations.

---

## Entry 16 — Parser-owned structured lineage and explanation

**Status:** Entirely deferred beyond 5.1.4 by owner decision 2026-12-08.
This includes `_symbol_query_ref` AST-to-`def_*` references, generator
non-emission, correspondence assertions, incremental complete-golden migration,
and structured lineage/report production. Retain the approved design below for
a future parser upgrade; none of it is a 5.1.4 release prerequisite.
**Handoff:** [complete 5.1.4 lineage plan](<./514 defect and enhancement requirements/complete-5.1.4-lineage-plan.md>).

### Goal and dependencies

Evaluate the handoff's proposal for the parser to publish a structured lineage
graph and a human-readable explanation derived from it, allowing RMCP to be a
thin consumer. The report describes desired scope topology, role participation,
token proof, typed leaves, recursive visibility, set operations, substitutions,
and optional source-impact tracing. Its proposed API and `PRESUMED` placeholder
shape are not yet approved. Coordinate query-variable representation and the
owner-specified warning with Entry 23, dictionary casing with Entry 27, and
ordered aliases with Entry 28; do not silently settle their open policies here.

### Required precursor — AST-to-symbol query reference

Before designing or implementing the lineage report, add one reserved,
non-generating metadata reference to every AST structure for which the parser
generates a published `def_*` symbol-table object tree. The serialized field is
`_symbol_query_ref`. “Query ref” is the common name for this metadata even when
the referenced tree is another scope kind: its value may be `queryN`, `unionN`,
`intersectN`, `valuesN`, or any future reference whose published definition is
`def_<reference>`. For example, `_symbol_query_ref=query3` points to
`def_query3`, while `_symbol_query_ref=union1` points to `def_union1`.

- Assign the reference when the parser creates the corresponding symbol scope;
  never recover it later from AST position, traversal order, aliases, names, or
  unrestricted symbol-table search.
- Cover top-level and nested SELECTs, CTE bodies, derived tables,
  scalar/predicate subqueries, set-operation composites and members, VALUES,
  and query-bearing DML/SCRIPT structures wherever those constructs publish a
  distinct `def_*` scope.
- Define `_symbol_query_ref` as metadata, not SQL syntax. Parser-owned and
  downstream SQL generators must ignore it, must not emit its value, and must
  exclude it from numeric-child counts, single-child unwrapping, ordering, and
  other AST-shape decisions.
- Preserve the field when an application transforms and republishes an AST;
  applications that only generate SQL may ignore it. Its absence identifies an
  older payload and must not be reconstructed by guessing.
- Prove exact one-to-one applicable-AST-structure/`def_*` correspondence, uniqueness within a
  parse result, correct nested/set-op/SCRIPT placement, and byte-equivalent SQL
  generation before and after metadata insertion.

This direct AST-to-`def_*` reference is the approved starting model. Build the
new lineage report only after it is present and verified, using the AST for
expression structure and the referenced symbol scope for name resolution and
visibility.

### Incremental full-golden migration

The existing AST tests must finish with complete literal expected strings that
include every `_symbol_query_ref`. Do not normalize the AST, remove the
metadata for comparison, replace full goldens with partial assertions, or use a
legacy compatibility assertion. Because the AST uses `HashMap` extensively,
adding an entry may also change serialized subtree order; do not broaden this
work into an ordered-map conversion merely to preserve old `toString()` order.
Review such ordering movement as part of the complete before/after AST instead.

1. Implement correspondence assertions first in a small set of representative
   scenarios: simple query, nested/derived query, CTE, set operation, VALUES,
   scalar/predicate subquery, DML, and SCRIPT.
2. In every scenario assert that each `_symbol_query_ref=x` resolves to
   `def_x`, each applicable `def_*` has the corresponding AST reference, nested
   and sibling references remain distinct, and SQL generators ignore the
   metadata.
3. Begin golden replacement with individual representative methods, then
   complete the smallest test classes. For each changed test capture the class
   and method, complete previous AST string, complete replacement AST string,
   and the references with their matching `def_*` entries.
4. Present the complete before/after strings for owner confirmation during the
   initial batches. Categorize observed differences as reference insertion,
   incidental `HashMap` ordering movement, or other structural/content change.
   The last category requires explanation and confirmation before accepting
   that test; ordering movement is reviewed rather than rejected automatically.
5. Replace the entire expected AST literal with the confirmed actual AST,
   including all references. Update no non-AST golden merely to make the batch
   pass.
6. Increase batch size only after confirmed clean results: representative
   methods, one small class, two or three small classes, medium classes, and
   finally one large matrix class at a time.
7. After each batch run the changed tests and all previously migrated tests
   cumulatively. Require interface, substitution, table/query dictionary,
   symbol-table, diagnostic, and generator expectations to remain exact and
   unchanged.
8. Once the capture/replacement mechanism is trusted, agree with the owner
   whether every remaining case still needs its full strings presented or
   whether the IDE source diff plus correspondence report is sufficient.
9. Run the full default parser accuracy suite only after the complete AST
   golden fleet has migrated. The final gate requires full literal AST goldens,
   complete correspondence coverage, unchanged non-AST contracts, and no
   metadata-normalization layer.

### Optional future linkage — deferred

Do not require AST-wide node identities, SELECT-item-to-interface identities,
per-occurrence links, or an `ast_symbol_links` sidecar in the initial Entry 29
delivery. If the simple query reference plus existing token/location evidence
later produces obvious and repetitive ambiguous or incorrect matches, a future
development cycle and release may evaluate those additions. Any such expansion
must remain versioned, preserve scope/interface visibility, avoid duplicating
AST and symbol-table semantics, and be separately approved from the initial
lineage-report contract.

### Phases and acceptance

1. Review the handoff, current parser consumer guides, available RMCP code and
   corpus evidence; verify external report paths and data availability rather
   than assuming they exist in this repository.
2. Approve the exact metadata placement, implement the AST
   `_symbol_query_ref` links to every corresponding `def_*` tree, document
   generator handling, complete the incremental full-golden migration above,
   and verify scope correspondence and generation invariance.
3. Define and approve the versioned lineage payload, explanation contract, backward
   compatibility, scope visibility, token evidence, leaf types, unresolved and
   presumed states, and explicit release scope. Agree measurable corpus
   thresholds before claiming completion.
4. Build source-anchored golden cases for each specified construct, including
   dependent queries, correlated references, set operations, ordered aliases,
   windows, VALUES, modifiers, scripts, and DML. Verify legal parent/child
   traversal, no sibling leakage, cycle termination, and graph/prose agreement.
5. Implement and verify the agreed parser contract; assess the live corpus and
   report resolvable, presumed and unresolved rates, hop depth, role coverage,
   dependent-subquery coverage, and source-impact reachability where in scope.
6. Document the consumer contract and coordinate RMCP adoption separately;
   retain existing compatibility behavior until a versioned transition is agreed.

**5.1.4 boundary:** complete Phases **1–2** only. Phases **3–6** are the future
lineage-report program and must not delay final Fall branch packaging.

**Out of scope without further approval:** assuming a concrete placeholder
schema, claiming presumed outputs are verified, unrestricted deep scope search,
changing RMCP in this repository, or promoting the optional node-level/sidecar
design into the initial delivery.

---

**Former:** 5.1.4 Entry **29**.

---

## Entry 17 — Panto template and snippet author remediation

**Status:** Tracking — author/product work; parser defects for the classified set are largely closed (5.1.4 Entries **20**, **30–31**).

**Full pattern catalog and row indices:** [panto-template-remediation-5.1.4.md](./panto-template-remediation-5.1.4.md) (evidence archive; open tracking lives in this entry).

### Summary (remediation doc header)

# Panto template and snippet remediation for PSS 5.1.4 validation

**Date:** 2026-11-11  
**Audience:** Panto query template and snippet authors (ALR, Enroll360, Partner_Data_Platform, PDP, Pagoda, Foundation, Finaid, AMS, Program Assistant teams)  
**Parser:** `pss-parse-5.1.4-1` (Fall-2026-Extensions; original extract report at `fab17ba`, upgrade guidance reviewed through 2026-12-08)

**Source data:** live extracts `bound_queries_11-10-2026.csv` (6,551 bound queries) and `snippets-11-10-2026.csv` (87,905 snippets), compared against `pss-parse-5.0.0-3`

## Summary

PSS 5.1.4 validates SQL that 5.0.0-3 accepted without checking. The saved
11-10-2026 comparison classified **172 bound queries and snippets** as requiring
author remediation under the stricter validation contract. This is a historical
classified count, not a fresh full-corpus total for today's branch. Some cases
are invalid SQL; others, such as duplicate names in a positional UNION that an
engine may execute, violate PSS's distinct output-interface contract. Pattern 6
is now under parser-defect review: its historical count must not be treated as
an established count of required author fixes. The patterns below retain the
original classification and possible workarounds.

**Release disposition (2026-11-13):** The owner accepts the remaining
author-classified issues in Patterns 1–5 and 7 for release with the corrective
guidance in those sections. The separately approved q5314, q5335, s8491, and
s8492 have Pattern 6 guidance below. Acceptance does not mean the SQL has
already been corrected or that 5.1.4 will accept the unchanged records;
authors must apply the applicable guidance and verify their SQL. Entry 20's
variable-outside defect is resolved and no longer an open bound-query
upgrade blocker.

| Pattern | What is wrong | Cases | Distinct templates / bundles |
|---|---|---|---|
| 1 | A UNION branch has two output columns with the same name | 111 | 37 |
| 2 | One SELECT list has two output columns with the same name | 17 | 13 |
| 3 | UNION branches have different numbers of columns | 1 | 1 |
| 4 | A table alias is used but never declared (and no join extension can supply it) | 16 | 15 |
| 5 | A column is read from a derived table or CTE that does not output it | 14 | 14 |
| 6 | Column-name variables are used across a derived-table boundary | 11 | 7 |
| 7 | Typos (stray characters) | 2 | 2 |

Many rows share a template name. The extract has no version or tenant column, so these are presumably per-tenant or per-version copies; fixing the source template should clear several rows at once. The index at the end lists every case.

## Author handoff checklist (rollout rules + affected rows)

Use this as the short author-facing handoff list when migrating to 5.1.4. For each rule, the "Affected rows" column lists the record IDs (`qN`/`sN`) and the best available name field already captured in this document.

| # | Author rule | Affected rows (record IDs) | Name field(s) to use in handoff |
|---|---|---|---|
| 1 | Fix duplicate output names inside UNION branches by aliasing branch outputs to the first-branch interface. | **Pattern 1 (111 cases):** `q860..q889`, `q891..q895`, `q900..q902`, `q2154`, `q2155`, `q2964..q2991`, `q2996..q3050`, `q3059`, `q3060`, `q3062`, `q3106`, `s36703`. | Domain/entity/query name and bundle names listed under **Pattern 1** distinct templates/bundles. |
| 2 | Make every SELECT-list output name unique (rename or remove duplicates). | **Pattern 2 (17 cases):** `q2168`, `q5217`, `s77918`, `s78210`, `s78379`, `s78385`, `s79125`, `s80357`, `s80358`, `s80359`, `s80360`, `s80361`, `s81144`, `s81145`, `s81146`, `s81147`, `s81148`. | Domain/entity/query name and Foundation bundle rows under **Pattern 2**. |
| 3 | Match set-operation branch column counts and positions exactly. | **Pattern 3 (1 case):** `q1703`. | `AMS / gifts_funds` (see **Pattern 3**). |
| 4 | Resolve undeclared/out-of-scope aliases (add missing joins, fix typo aliases, or expose columns from inner scope). | **Pattern 4 (16 cases):** `q33`, `q508`, `q746`, `q1280`, `q1323`, `q1324`, `q1476`, `q1669`, `q2910`, `q3676`, `q3870`, `q4154`, `q5112`, `q5137`, `q6290`, `q6304`. | Domain/entity/query names in **Pattern 4** index table. |
| 5 | Export required columns from derived tables/CTEs before outer references; fix alias typos in exported names. | **Pattern 5 (14 cases):** `q2969`, `q3700`, `q3731`, `q5124`, `q6293`, `s78384`, `s78400`, `s78415`, `s78701`, `s78754`, `s78755`, `s78756`, `s78982`, `s78983`. | Domain/entity/query names and bundle names in **Pattern 5** index table. |
| 6 | For variable-across-boundary SQL, provide stable exported aliases (or use concrete exported names where binding is fixed). | **Pattern 6 (11 cases):** `q5201`, `q5286`, `q5287`, `q5288`, `q5289`, `q5290`, `q5291`, `q5314`, `q5335`, `s8491`, `s8492`. | PDP/ALR query names and Foundation bundles in **Pattern 6** section and index. |
| 7 | Remove typos/stray characters (`]`, trailing `\\`, etc.). | **Pattern 7 (2 cases):** `q5128`, `s6989`. | `Pagoda / TRANSFER_COURSEWORK` and `ALR Partner Code Mapping` rows under **Pattern 7**. |
| 8 | If alias supply depends on join extension, include the `<join_extension...>` variable and bind to a snippet declaring required aliases. | Not part of the 172-case remediation index; identify by diagnostics: `JOIN_EXTENSION_REQUIRED` (and downgraded qualified-source severe warning). | Template/bundle identity from current run outputs; see join-extension notes in this document. |
| 9 | IN_LIST snippets must be wrapped in parentheses when parsed at `IN_LIST` endpoint. | No fixed static row subset in this file; apply to snippet records routed through `IN_LIST` endpoint. | Snippet endpoint field + snippet record ID (`sN`) in run outputs. |
| 10 | No author change is required for registered double-quoted Snowflake date/time parts on the completed 5.1.4 parser. For compatibility with older candidate builds, use a bare part (`DATEDIFF(dd, …)`) or a single-quoted part (`DATEDIFF('dd', …)`). | Entry 30 closed the parser defect for rows **138, 193, 306, 325, 333, 346, 347, 360**. | ALR Applicant, ApplicantStarters, Inquiry, MiscellaneousOne, and MiscellaneousTwo query names in that report. |
| 11 | Verification gate: parse corrected SQL/snippets on 5.1.4 and require `getFatalErrorCount()==0` (allow expected `JOIN_EXTENSION_REQUIRED` severe warnings only where applicable). | Applies to author-corrected `q*`/`s*` rows above; the eight Entry 30 date-part rows pass unchanged. | Use row IDs plus domain/entity/query or bundle names from pattern tables for sign-off tracking. |

For full row-by-row detail (record ID, domain/entity/query or bundle, first error location, and first fatal message), use the index tables under **Pattern 1..7** later in this document.

**Verification gate for authors:** parse corrected SQL/snippets on 5.1.4+ and require `getFatalErrorCount()==0` (allow expected `JOIN_EXTENSION_REQUIRED` severe warnings where applicable).

**MAESTRO fleet semantic rows (Entry 19):** 45 statements parsed on 5.1.4 but failed walker checks — largely **duplicate interface names**, **INSERT column-count mismatch** on multi-insert scripts, and **qualified/unqualified column** resolution in APS/campus transforms. Treat as **author SQL / Medusa script-shape** remediation unless investigation shows a parser defect; cross-check with Patterns 1–2 and 3–5 before opening new parser entries. Full row list: [REPORT.md § Semantic failures](./maestro-minos-pss-514-assessment/REPORT.md).

---

## Entry 19 — MAESTRO minos Postgres transformation fleet (corpus-driven)

**Status:** Not started — assessment evidence **2026-12-22**  
**Evidence:** [maestro-minos-pss-514-assessment/](./maestro-minos-pss-514-assessment/) ([REPORT.md](./maestro-minos-pss-514-assessment/REPORT.md), [TEST_FIXTURE_INDEX.md](./maestro-minos-pss-514-assessment/TEST_FIXTURE_INDEX.md), [TOOLING.md](./maestro-minos-pss-514-assessment/TOOLING.md))  
**Source workspace:** MAESTRO `maestro-workspace` (minos products, analytics_load_monitoring, platform_analytics, pas_ad_hoc_scripts, redash utils)  
**Parser baseline:** `pss-parse-5.1.4-1`, SCRIPT endpoint (+ per-statement SQL endpoint recorded in assessment)

### Fleet snapshot (5.1.4)

| Metric | Value |
|--------|------:|
| `.sql` files / statements | 1192 / 1952 |
| Statements passing (no FATAL) | 847 (43%) |
| Failures (syntax + semantic) | 1105 |
| Failures neutralizable by grammar-only rewrites | 635 (57% of failures) |
| Distinct **grammar / lexer** gap labels (fleet REPORT) | **35** in first fleet drop; **+4** classifier labels in Minos tool (appendix) |
| Headline volume drivers (first blocker) | `TRUNCATE … RESTART IDENTITY` (322), `trim` without `FROM` (227), `CREATE INDEX` variants (102), `INSERT … WITH` after target (23), `CREATE TEMP TABLE` (22), plus Snowflake DDL (60) and utilities/templates (111 maintenance, 86 Medusa slots) |

The zip evidence bundle adds **45 neutralization chains** and **~50 `by-first-blocker` example folders** — blockers such as `INSERT_TARGET_THEN_WITH` often appear **late in a chain** (only **9** of **23** statements have it as the *sole* blocker) because the same script file usually opens with `TRUNCATE` / `trim` failures first.

Scripts underperform because most ETL pipelines interleave DML with `TRUNCATE`, `ANALYZE`/`VACUUM`, and index DDL. Snowflake-heavy `analytics_load_monitoring` and psql `redash/utils` failures are expected for a Postgres-oriented gate; scope them separately in phase **P4**.

### Goals

1. Raise MAESTRO SCRIPT-endpoint pass rate for **Postgres transformation SQL** (aps, campus, esiq, enrollmentiq, transfer, alr* insert pipelines) without weakening Panto snippet contracts.
2. Sequence work so **sole blockers** and **high neutralization yield** land first (truncate options, Postgres `trim`, core Postgres DML/query syntax).
3. Fold overlapping Snowflake and shared aggregate/literal work into **Entries 3**, **6**, and **12** rather than duplicating specs.
4. Document explicit **out-of-parser** buckets (maintenance statements, psql, PL/pgSQL `DO`, Medusa custom-step slots).
5. Re-run the assessment as a **5.1.5 release gate** (see **Entry 1**).

### Blocker → delivery mapping

| Root cause (assessment label) | Type | First-blocker stmts | Deliver in | Disposition |
|------------------------------|------|--------------------:|------------|-------------|
| `TRUNCATE_RESTART_IDENTITY` | Postgres grammar | 322 | **19.1** + **12** truncate | Sole blocker — ship early |
| `TRIM_WITHOUT_FROM` | Postgres grammar | 227 | **19.1** | Sole blocker — ship early |
| `PG_MAINTENANCE_STATEMENT` | Utility | 111 | — | **Out of scope** for lineage parser; optional SCRIPT “utility statement” no-op parse |
| `CREATE_INDEX_VARIANT` | Postgres DDL | 102 | **12** + **19.3** | Index DDL grammar |
| `MEDUSA_CUSTOM_SQL_SLOT` | Product template | 86 | — | Medusa custom-step companion files; not PSS SQL |
| `SNOWFLAKE_CREATE_OR_REPLACE` | Snowflake DDL | 60 | **12** | See Entry 12 fleet table |
| `INSERT_TARGET_THEN_WITH` | Postgres DML | 23 (9 sole) | **19.2a** | Postgres `INSERT INTO t (a,b) WITH cte AS (…) SELECT …` — see below |
| `CREATE_TEMP_TABLE` | Postgres DDL | 22 | **19.3** | Temp table DDL |
| `DISTINCT_ON` | Postgres query | 8 | **19.2** | |
| `SELECT_WHERE_WITHOUT_FROM` | Postgres query | 7 | **19.2** | Quality-gate metric selects |
| `JSON_OPERATOR` (`->`, `->>`, `#>>`) | Postgres grammar | 6 | **19.2** | |
| `AT_TIME_ZONE` | Postgres grammar | 7 | **19.2** | |
| `POSTFIX_NOTNULL` / `ISNULL` | Postgres grammar | 4 | **19.2** | |
| `E_ESCAPE_STRING` | Lexer/grammar | 6 | **6** / **19.2** | |
| `STRING_LITERAL_BACKSLASH` | Lexer | 4 | **6** | |
| `WITH_RECURSIVE` | Query | 3 | **19.2** | |
| `CTE_COLUMN_LIST` | Query | 3 | **19.2** | |
| `CTE_INSIDE_SUBQUERY` | Query | 3 | **19.2** | Residual after other fixes |
| `SUBSTRING(… FROM …)` | Postgres grammar | 2 | **19.2** | |
| `ARRAY[…]`, `ARRAY(SELECT …)`, `::type[]` | Postgres grammar | 8+ | **19.2** | |
| `MERGE`, variant path `col:field` | Snowflake | 5 | **19.4** / new MERGE slice | analytics_load_monitoring only |
| `AGGREGATE_*`, `WITHIN_GROUP_LISTAGG` | Aggregates | 3–8 each | **3** | See Entry 3 fleet table |
| `NAMED_ARGUMENT` (`make_interval`) | Postgres datetime | 2 | **2** Slice E | |
| `VARIABLE_AS_QUALIFIER` / `VARIABLE_IN_QUALIFIED_NAME` | Substitution | 7 | **10** / product | `FROM <schema>.table` — 3 stmt fail only on placement |
| `PSQL_*`, `PG_DO_BLOCK`, `SET search_path` | Client / procedural | 3–8 | — | **Out of scope** |
| `SEMANTIC:*` | Walker | 45 total | **17** / author | See Entry 17 fleet note |
| Invalid SQL (`#` comments, `IN ()`, EOF) | Source | few | — | Author fix |

### Phased delivery

#### 19.1 — Postgres ETL script high yield (P0)

**Target:** clear **549** sole-blocker statements from the top two rows plus unblock chained rewrites that depend on them.

- [ ] **19.1a** — `TRUNCATE table [ONLY] … RESTART IDENTITY [CASCADE]` on Postgres truncate production; dialect flag via `SqlGrammarDialectRuleRegistry`.
- [ ] **19.1b** — Postgres `trim` spec: `trim([leading\|trailing\|both] [characters] from] source)` including `trim(both 'x')` without `FROM`.
- [ ] Tests: `SqlEventWalkerMaestroFleetPostgresEtlV0Test` — fixtures `TRUNCATE_RESTART_IDENTITY/01-*.sql`, `TRIM_WITHOUT_FROM/01-*.sql` ([TEST_FIXTURE_INDEX.md](./maestro-minos-pss-514-assessment/TEST_FIXTURE_INDEX.md)); goldens on SCRIPT + representative INSERT/UPDATE wrappers from same paths.

**Acceptance:** neutralization replay of assessment rewrites passes for all **322 + 227** sole-blocker statements; no regression on existing Postgres `TRUNCATE` / `trim` Snowflake-neutral controls.

#### 19.2 — Postgres DML and query syntax (P1)

Bounded grammar/walker work for fleet blockers not covered by Entries **2–7**.

##### 19.2a — `INSERT INTO target (cols…) WITH … SELECT …` (Postgres insert source)

**Fleet:** **23** statements (**22** files), assessment label `INSERT_TARGET_THEN_WITH`; **14** additional neutralization chains start with this construct after earlier fixes. Canonical example: [examples/INSERT_TARGET_THEN_WITH/01-insert_gdyieldiq.sql](./maestro-minos-pss-514-assessment/examples/INSERT_TARGET_THEN_WITH/01-insert_gdyieldiq.sql) (`insert_gdyieldiq.sql` — column list, blank line, then `WITH surveyresponse_ytd_cte AS (…) SELECT …`).

**Parser gap:** `postgres_insert` reuses `snowflake_insert` → `insert_target_table_primary` + `insert_source_primary`, and `insert_source_primary` allows only `query_expression` (no leading `WITH`), `VALUES`, or a variable. Postgres allows (and MAESTRO uses) **`WITH` between the insert target and the query**. The grammar comment in `SQLSelectParser.g4` documents Postgres `[ WITH … ] INSERT … { query }`, but the implemented path does not attach `with_query` to the insert source; `with_query` is only at script/CTE/script-statement level today.

**Implementation sketch:**

- [ ] Extend `postgres_insert` (or `insert_source_primary` on the Postgres branch) to accept optional leading `with_query` **after** the target column list and **before** `query_expression` / `VALUES` / defaults — mirror Postgres BNF, not Snowflake’s `INSERT … SELECT`-only source shape.
- [ ] Walker: treat the insert source like a `with_query` + inner `query_expression` for `def_*` / interface / CTE scope (same visibility rules as `WITH` leading a standalone `SELECT`).
- [ ] Regression: class `SqlEventWalkerMaestroFleetPostgresInsertSourceV0Test` — all **23** fleet statements; minimum fixtures: `INSERT_TARGET_THEN_WITH/02-insert_into_aps_gdoperatingledger.sql`, `03-05_1_1_insert_gdstudentbyterm.sql`, [01-insert_gdyieldiq.sql](./maestro-minos-pss-514-assessment/examples/INSERT_TARGET_THEN_WITH/01-insert_gdyieldiq.sql).

**Note:** This is distinct from `INSERT … WITH` at the **statement** prefix (already modeled elsewhere) and from `WITH` **inside** a subquery (`CTE_INSIDE_SUBQUERY`, 3 residuals).

##### 19.2b — Other Postgres query/DML gaps (fleet appendix)

Implement under `SqlEventWalkerMaestroFleetPostgresQueryV0Test` unless noted; **one test method per blocker label** using the canonical file in [TEST_FIXTURE_INDEX.md](./maestro-minos-pss-514-assessment/TEST_FIXTURE_INDEX.md).

- [ ] `SELECT_WHERE_WITHOUT_FROM` — `01-testing_backfill_logic.sql`; probe chain ends in `OTHER_SYNTAX` on token `FROM` — deliver `SELECT … WHERE` without `FROM` **and** triage residual (may need nested `FROM (SELECT 1)` injection shape from Minos neutralizer)
- [ ] `DISTINCT_ON` + `ORDER_BY_IS_NULL` — same backfill fixture; chain shows `ORDER BY Major_Cd IS NULL` inside `DISTINCT ON` subquery (neutralizes to PASS at `ORDER_BY_IS_NULL` step)
- [ ] `CAST_IN_VALUES` — `testing_alerts_cases.sql` extract (`VALUES (…, '…'::timestamp, …)`)
- [ ] `WITH_RECURSIVE`; `CTE_COLUMN_LIST`; `CTE_INSIDE_SUBQUERY` (residual)
- [ ] JSON operators; `AT TIME ZONE`; postfix `NOTNULL`/`ISNULL`
- [ ] `SUBSTRING(x FROM pat)` (`SUBSTRING_FROM`); two-argument regex `SUBSTRING(x, 'pattern')` (`SUBSTRING_REGEX_2ARG` — classifier; see `insert_into_aps_eabcourselkp.sql` neutralization chain in zip)
- [ ] Array constructors; `ARRAY(SELECT …)`; `::type[]`; `LIKE` / `NOT LIKE ALL|ANY (ARRAY[…])`
- [ ] `PARENTHESIZED_JOIN`; `NEGATIVE_LITERAL_IN_VALUES`; `BOOLEAN_IS_TRUE`
- [ ] `concat ||` vs `+` precedence (`CONCAT_MIXED_WITH_ARITHMETIC` — 1 stmt; classify before implementing)
- [ ] Keyword-as-identifier (`hour`, …) — policy in extensions changelog

##### 19.2c — Classifier extensions (Minos tool; probe or next fleet run)

Add to `SqlEventWalkerMaestroFleetPostgresQueryV0Test` (or DDL class) with **synthetic + fleet** SQL once located:

- [ ] `REGEX_MATCH_OPERATOR` — `~`, `~*`, `!~`, `!~*`
- [ ] `PARENTHESIZED_WITH_QUERY` — `(WITH cte AS (…) SELECT …)`
- [ ] `CREATE_TABLE_IF_NOT_EXISTS` — coordinate **Entry 12** (`SqlEventWalkerMaestroFleetPostgresDdlV0Test`)

Register Postgres-only paths on the statement dialect collector; mixed Snowflake+Postgres in one statement remains FATAL per Entry **1** policy.

#### 19.3 — DDL expansions (coordinate Entry 12)

- [ ] **19.3a** — `CREATE TEMP[TEMPORARY] TABLE` (22 sole blockers)
- [ ] **19.3b** — Postgres `CREATE INDEX` variants (**9.D2**)
- [ ] Generator / lineage: index and temp-table statements may remain shallow symbol tables if product confirms “parse for SCRIPT validation only”

#### 19.4 — Snowflake fleet slices (analytics_load_monitoring)

- [ ] `CREATE OR REPLACE TABLE/TASK` (**12**)
- [ ] `MERGE INTO` (4 stmts) — new bounded MERGE grammar or explicit deferral with documented exclusion
- [ ] Snowflake variant path `document:job_id` (1 stmt) — coordinate with JSON/variant expression policy

#### 19.5 — Corpus gate and maintenance

- [ ] Copy or CI-mount Minos `pss_assessment` runner; publish pass-rate and blocker delta vs 5.1.4 baseline in release notes
- [ ] Optional: opt-in slow regression profile `-Pmaestro-fleet` loading SQL from `maestro-minos-pss-514-assessment/examples/by-first-blocker/**` (default accuracy suite unchanged)
- [ ] When closing Entry 19, copy Minos `report/statements.csv` into this folder and refresh [TEST_FIXTURE_INDEX.md](./maestro-minos-pss-514-assessment/TEST_FIXTURE_INDEX.md) counts

### Regression test classes (Entry 19)

| Class | Phase | Scope |
|-------|-------|--------|
| `SqlEventWalkerMaestroFleetPostgresEtlV0Test` | 19.1 | `TRUNCATE_RESTART_IDENTITY`, `TRIM_WITHOUT_FROM` |
| `SqlEventWalkerMaestroFleetPostgresInsertSourceV0Test` | 19.2a | `INSERT_TARGET_THEN_WITH` |
| `SqlEventWalkerMaestroFleetPostgresQueryV0Test` | 19.2b–c | Query/DML grammar appendix (+ probe labels) |
| `SqlEventWalkerMaestroFleetPostgresDdlV0Test` | 19.3 | Temp table, index variants, `CREATE TABLE IF NOT EXISTS` |
| `SqlEventWalkerMaestroFleetSnowflakeDmlV0Test` | 19.4 | MERGE, variant path, Snowflake DDL |
| `SqlEventWalkerMaestroFleetAggregateSignaturesV0Test` | 3 + 19 | Overlap Entry **3** fleet aggregates |
| `SqlEventWalkerMaestroFleetStringLiteralV0Test` | 6 + 19 | Overlap Entry **6** backslash / `E''` |
| `SqlEventWalkerMaestroFleetSubstitutionQualifierV0Test` | 10 | `<schema>.table` variable placement |

Per-label canonical paths: [TEST_FIXTURE_INDEX.md](./maestro-minos-pss-514-assessment/TEST_FIXTURE_INDEX.md).

### Appendix — grammar / lexer gaps (5.1.4 fleet + Minos classifier)

Fleet counts from [REPORT.md § Root causes](./maestro-minos-pss-514-assessment/REPORT.md). **First** / **Involved** / **Sole** as in the assessment. Rows with **fleet n/a** are implemented in Minos `rootcause.js` but had no first-blocker hit in the Dec 2026 full scan — still ship grammar tests (synthetic or chain-extracted SQL).

| Label | First | Involved | Sole | Phase |
|-------|------:|---------:|-----:|-------|
| `TRUNCATE_RESTART_IDENTITY` | 322 | 322 | 322 | 19.1a |
| `TRIM_WITHOUT_FROM` | 227 | 229 | 227 | 19.1b |
| `CREATE_INDEX_VARIANT` | 102 | 102 | 0 | 19.3b / 12 |
| `SNOWFLAKE_CREATE_OR_REPLACE` | 60 | 60 | 0 | 19.4 / 12 |
| `INSERT_TARGET_THEN_WITH` | 23 | 23 | 9 | **19.2a** |
| `CREATE_TEMP_TABLE` | 22 | 22 | 22 | 19.3a |
| `DISTINCT_ON` | 8 | 10 | 4 | 19.2b |
| `SELECT_WHERE_WITHOUT_FROM` | 7 | 12 | 3 | 19.2b |
| `AT_TIME_ZONE` | 7 | 8 | 2 | 19.2b |
| `ARRAY_CONSTRUCTOR` | 6 | 8 | 2 | 19.2b |
| `E_ESCAPE_STRING` | 6 | 7 | 6 | 6 / 19.2b |
| `JSON_OPERATOR` | 6 | 7 | 4 | 19.2b |
| `POSTFIX_NOTNULL` | 4 | 8 | 3 | 19.2b |
| `STRING_LITERAL_BACKSLASH` | 4 | 8 | 1 | 6 |
| `AGGREGATE_DISTINCT` | 4 | 4 | 3 | 3 |
| `KEYWORD_AS_IDENTIFIER` | 4 | 4 | 3 | 19.2b |
| `MERGE_STATEMENT` | 4 | 4 | 0 | 19.4 |
| `AGGREGATE_ORDER_BY` | 3 | 8 | 3 | 3 |
| `AGGREGATE_FILTER` | 3 | 6 | 1 | 19.2b |
| `CTE_INSIDE_SUBQUERY` | 3 | 3 | 0 | 19.2b |
| `WITHIN_GROUP_LISTAGG` | 3 | 3 | 3 | 3 |
| `WITH_RECURSIVE` | 3 | 3 | 0 | 19.2b |
| `SUBSTRING_FROM` | 2 | 4 | 2 | 19.2b |
| `CAST_IN_VALUES` | 1 | 1 | 0 | 19.2b |
| `LIKE_ALL_ANY_ARRAY` | 1 | 1 | 0 | 19.2b |
| `NEGATIVE_LITERAL_IN_VALUES` | 1 | 1 | 1 | 19.2b |
| `PARENTHESIZED_JOIN` | 1 | 1 | 0 | 19.2b |
| `SNOWFLAKE_VARIANT_PATH` | 1 | 1 | 0 | 19.4 |
| `CTE_COLUMN_LIST` | 0 | 3 | 0 | 19.2b |
| `NAMED_ARGUMENT` | 0 | 2 | 0 | 2 |
| `ARRAY_TYPE_CAST` | 0 | 4 | 0 | 19.2b |
| `ARRAY_SUBQUERY` | 0 | 1 | 0 | 19.2b |
| `BOOLEAN_IS_TRUE` | 0 | 1 | 0 | 19.2b |
| `ORDER_BY_IS_NULL` | 0 | 1 | 0 | 19.2b |
| `STRING_AGG_AS_WINDOW` | 0 | 1 | 0 | 3 / 19.2b |
| `CREATE_TABLE_IF_NOT_EXISTS` | — | — | — | 19.2c / 12 (classifier only) |
| `REGEX_MATCH_OPERATOR` | — | — | — | 19.2c |
| `SUBSTRING_REGEX_2ARG` | — | — | — | 19.2b (see `eabcourselkp` chain) |
| `PARENTHESIZED_WITH_QUERY` | — | — | — | 19.2c |

Labels with **first = 0** in the fleet table never surface as the first syntax error but still block statements deeper in neutralization chains (often combined with `INSERT_TARGET_THEN_WITH` or finance `WITH RECURSIVE` inserts).

### Out of scope (document, do not implement as query lineage)

| Bucket | Rationale |
|--------|-----------|
| `ANALYZE`, `VACUUM`, `REINDEX` | No column lineage; utility scripts |
| `DO $$ … $$`, psql `\`, `:'var'` | Not server SQL |
| Medusa `{custom_sql_*}` companion files | Template orchestration |
| `redash/utils` psql | Client environment |

### Cross-entry dependencies

| Entry | Relationship |
|-------|----------------|
| **1** | MAESTRO re-assessment before 5.1.5 sign-off |
| **2** | `MAKE_INTERVAL` named args, Slice **E** |
| **3** | Distinct/ordered/filter aggregates, `LISTAGG` within group |
| **6** | Backslash literals + `E''` strings |
| **12** | Index / `OR REPLACE` / structured truncate options |
| **13** | Generator follow-through for new Postgres surfaces |
| **17** | Semantic duplicate interfaces / insert mismatch patterns |
| **20** | Pagoda runtime Postgres corpus — second fleet; **5.1.5 completion gate** (Entry **1**) |

**Enhancement workflow:** all Postgres grammar work under Entry **19** (and linked Entries **2–7**, **12**) must follow [PostgreSQL / Snowflake dialect syntax — standard enhancement workflow](#postgresql--snowflake-dialect-syntax--standard-enhancement-workflow).

### Acceptance (Entry 19 closeout)

1. Minos assessment **Postgres product** statement pass rate improves vs 5.1.4 baseline (owner sets target; suggest ≥75% for `minos/products/aps` + `campus` excluding out-of-scope utilities).
2. Zero regressions on default parser result-accuracy suite.
3. Each implemented blocker category has ≥1 SQL regression using the canonical fixture in [TEST_FIXTURE_INDEX.md](./maestro-minos-pss-514-assessment/TEST_FIXTURE_INDEX.md) (or documented synthetic SQL for classifier-only rows).
4. `sql-grammar-extensions-since-2026-01-01.md` updated for user-visible Postgres/Snowflake additions.

Entry **19** closeout does **not** by itself satisfy the **5.1.5** ship gate for Pagoda product Postgres SQL — that requires **Entry 20** (see Entry **1**).

---

## Entry 20 — Pagoda runtime PostgreSQL query corpus (extraction + assessment)

**Status:** Not started — **no corpus file is in this repository today** (2026-12-22).  
**Distinct from:** Panto catalog domain **`Pagoda`** (~94 bound queries + snippets in `bound_queries_11-10-2026.csv` / `snippets-11-10-2026.csv`), which are **Snowflake-oriented** template SQL for Query Tool / RMCP, not SQL executed inside Pagoda against a customer Postgres database.

### Why this entry exists

MAESTRO/minos (**Entry 19**) covers **transformation-fleet** Postgres ETL scripts in `maestro-workspace`. Pagoda additionally runs **stored or generated SQL against PostgreSQL** in product runtime (reports, exports, institutional connectors, etc.). That body of text was **not** extracted into `pss` during the 5.1.4 Panto extract work. Without a dedicated corpus and assessment, Postgres grammar gaps unique to Pagoda runtime SQL are invisible in the workplan.

### Goals

1. **Extract** a complete, deduplicated corpus of Postgres-target SQL from the Pagoda application database (owner supplies connection, schema, and export query — typically tables holding saved queries, report SQL, job definitions, or similar; document the exact filter in the corpus `README.md`).
2. **Package** evidence like Entry **19**: `REPORT.md`, optional `statements.csv` / diagnostics, `examples/by-first-blocker/`, and [TEST_FIXTURE_INDEX.md](./maestro-minos-pss-514-assessment/TEST_FIXTURE_INDEX.md)-style index under `parse/documents/pagoda-runtime-postgres-corpus/`.
3. **Assess** with `pss-compatibility-assessment` (or the same Minos runner documented in [TOOLING.md](./maestro-minos-pss-514-assessment/TOOLING.md)): baseline **5.1.4** (or first shipping candidate), then re-run on **5.1.5** after grammar slices land.
4. **Feed the workplan:** new blocker labels merge into Entry **19** appendix with provenance column **Pagoda-runtime**; duplicates against MAESTRO labels extend acceptance tests with Pagoda canonical SQL where shapes differ.
5. Satisfy the **5.1.5 completion gate** in Entry **1** before owner sign-off on Postgres coverage for the Pagoda product.

### Phases

#### 20.1 — Corpus extraction (P0)

- [ ] **20.1a** — Owner documents Pagoda DB source(s): table(s), column(s), versioning, and inclusion rules (e.g. active-only, exclude test tenants, handle parameter placeholders).
- [ ] **20.1b** — Export to files (one statement per file or normalized `statements.csv` + optional `.sql` tree); preserve stable ids for traceability.
- [ ] **20.1c** — Check in corpus under `parse/documents/pagoda-runtime-postgres-corpus/` with `README.md` (provenance, row counts, export date, PII/redaction policy).

#### 20.2 — Compatibility assessment (P0)

- [ ] **20.2a** — Run assessment on **5.1.4** parser JAR; publish `REPORT.md` with first-blocker / involved / sole counts and semantic residual bucket.
- [ ] **20.2b** — Copy canonical examples per root-cause label; maintain `TEST_FIXTURE_INDEX.md` mapping label → regression class.
- [ ] **20.2c** — Compare blocker label set to Entry **19** appendix; tag **new-only**, **overlap**, and **Pagoda-only volume** in the report.

#### 20.3 — Workplan integration (P1)

- [ ] **20.3a** — For each **new** label, add Entry **19** sub-step or cross-link (**2**, **3**, **6**, **12**) with Pagoda-runtime counts.
- [ ] **20.3b** — Implement grammar using [PostgreSQL / Snowflake dialect syntax — standard enhancement workflow](#postgresql--snowflake-dialect-syntax--standard-enhancement-workflow).
- [ ] **20.3c** — Add regression class prefix e.g. `SqlEventWalkerPagodaRuntimePostgresV0Test` (or extend MAESTRO fleet classes when label is shared).

#### 20.4 — 5.1.5 release re-assessment (gate)

- [ ] Re-run full Pagoda runtime corpus on shipping **5.1.5** JAR; attach delta to Entry **1** release notes and corpus `REPORT.md`.

### Out of scope

| Bucket | Rationale |
|--------|-----------|
| Panto `Pagoda` domain Snowflake snippets | Covered by Entry **1** Panto extract / Entry **17** remediation |
| Non-Postgres Pagoda SQL (if any) | Tag and exclude in export filter; document in README |
| Pagoda application UI / API | Product code; only SQL text is in scope |

### Acceptance (Entry 20 closeout)

1. Complete corpus lives in-repo with documented extraction method and statement count.
2. At least one full **5.1.4** (or first-baseline) and one **5.1.5** assessment report exists.
3. Every **new** grammar/lexer first-blocker label from Pagoda runtime has a workplan owner (Entry **19** or linked entry) and ≥1 regression fixture.
4. Entry **1** Pagoda runtime Postgres corpus gate checklist is satisfied.

---

## Entry 18 — Deferred PIVOT large-sample goldens (optional)

**Status:** Optional — refresh only if product wants locked goldens on `@Ignore` live-sample shapes.

**Former:** symbol-table consolidation worklist § **17.7.7-deferred-large-sample-goldens**.

**Tests:** `largeStudentgeneralQueryParse*` and related live-sample classes in [phase-17.7.7-pivot-test-catalog.md](./phase-17.7.7-pivot-test-catalog.md).

**Policy:** Do not auto-refresh PIVOT/UNPIVOT goldens without owner confirmation (`.cursor/rules/relational-modifier-resolution.mdc`).

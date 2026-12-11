# SQL grammar future enhancements workplan

**Status:** Open, unversioned backlog for the parser release after 5.1.4.

This workplan records grammar and walker enhancements that are not part of the
signed-off 5.1.4 artifacts. Moving an item into a numbered release requires an
explicit owner scope decision. Discuss and approve the parser-change boundary
before modifying grammar, walker, diagnostics, or generated artifacts.

## Entry 1 — Snowflake aggregate signatures, qualifiers, ordering, and wildcards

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

## Entry 2 — Snowflake PIVOT static selector values and aliases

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

## Entry 3 — Tuple endpoint parity for one source plus relational modifier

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

## Entry 4 — Snowflake string-literal escapes and regex-bearing functions

**Status:** Confirmed lexer omission in both 5.1.3 and 5.1.4; implementation not
started.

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

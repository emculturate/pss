#!/usr/bin/env python3
"""Extract and replay the eight Entry 30 quoted datetime-part cases."""

from __future__ import annotations

import argparse
import hashlib
import json
import re
import subprocess
from pathlib import Path


REPO = Path(__file__).resolve().parents[2]
REPORT = (
    REPO
    / "parse/docs/rmcp-handoff/5.1.4-panto-outstanding"
    / "Investigate 514 Diffs Further.md"
)
FIXTURE_DIR = REPORT.parent / "sql"
DEFAULT_JAR = REPO / "parse/target-maven/pss-parse-5.1.4-1-fat.jar"
DEFAULT_SUMMARY = REPORT.parent / "entry30-current-source-replay.json"
ENTRY30_ROWS = (138, 193, 306, 325, 333, 346, 347, 360)


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser()
    parser.add_argument("--jar", type=Path, default=DEFAULT_JAR)
    parser.add_argument("--summary", type=Path, default=DEFAULT_SUMMARY)
    parser.add_argument("--extract-only", action="store_true")
    return parser.parse_args()


def extract_cases() -> dict[int, dict[str, str]]:
    report_text = REPORT.read_text(encoding="utf-8")
    heading_pattern = re.compile(
        r"^### Row (?P<row>\d+) — `(?P<name>[^`]+)`\s*$",
        re.MULTILINE,
    )
    headings = list(heading_pattern.finditer(report_text))
    sections: dict[int, tuple[str, str]] = {}
    for index, heading in enumerate(headings):
        row = int(heading.group("row"))
        start = heading.end()
        end = headings[index + 1].start() if index + 1 < len(headings) else len(report_text)
        sections[row] = (heading.group("name"), report_text[start:end])

    cases: dict[int, dict[str, str]] = {}
    for row in ENTRY30_ROWS:
        if row not in sections:
            raise RuntimeError(f"Missing report section for row {row}")
        name, section = sections[row]
        sql_match = re.search(
            r"- Query SQL:\s*\n\s*```sql\s*\n(?P<sql>.*?)\n```",
            section,
            re.DOTALL,
        )
        if sql_match is None:
            raise RuntimeError(f"Missing Query SQL block for row {row}")
        sql = sql_match.group("sql")
        fixture = FIXTURE_DIR / f"investigate-514-row-{row}.sql"
        fixture.write_text(sql + "\n", encoding="utf-8")
        cases[row] = {
            "name": name,
            "fixture": str(fixture.relative_to(REPO)),
            "sql": sql,
        }
    return cases


def git_revision() -> str:
    return subprocess.check_output(
        ["git", "rev-parse", "HEAD"],
        cwd=REPO,
        text=True,
    ).strip()


def replay(jar: Path, cases: dict[int, dict[str, str]]) -> dict[str, object]:
    if not jar.is_file():
        raise RuntimeError(f"Parser JAR not found: {jar}")

    result: dict[str, object] = {
        "sourceRevision": git_revision(),
        "workingTreeIncludesEntry30Fix": True,
        "parserJar": str(jar.relative_to(REPO) if jar.is_relative_to(REPO) else jar),
        "parserJarSha256": hashlib.sha256(jar.read_bytes()).hexdigest(),
        "endpoint": "SQL",
        "cases": [],
    }

    for row in ENTRY30_ROWS:
        case = cases[row]
        process = subprocess.run(
            ["java", "-cp", str(jar), "cli.SqlParseBulk", "SQL"],
            cwd=REPO,
            input=case["sql"],
            text=True,
            capture_output=True,
            check=True,
        )
        payload = json.loads(process.stdout)
        diagnostics = []
        for bucket in ("errors", "messages"):
            for diagnostic in payload.get(bucket, []):
                diagnostics.append(
                    {
                        "severity": diagnostic.get("severity"),
                        "code": diagnostic.get("code"),
                        "line": diagnostic.get("line"),
                        "charPositionInLine": diagnostic.get("charPositionInLine"),
                        "tokenText": diagnostic.get("tokenText"),
                        "message": diagnostic.get("message"),
                    }
                )
        serialized_payload = json.dumps(payload, ensure_ascii=False)
        result["cases"].append(
            {
                "row": row,
                "name": case["name"],
                "fixture": case["fixture"],
                "ok": payload.get("ok"),
                "parsePartial": payload.get("parsePartial", False),
                "fatalErrorCount": payload.get("fatalErrorCount", 0),
                "invalidDatetimePartCount": sum(
                    item["code"] == "INVALID_DATETIME_PART" for item in diagnostics
                ),
                "quotedDdPhysicalArtifact": '\\"dd\\"' in serialized_payload,
                "diagnostics": diagnostics,
            }
        )
    return result


def main() -> None:
    args = parse_args()
    cases = extract_cases()
    if args.extract_only:
        for row in ENTRY30_ROWS:
            print(f"{row}: {cases[row]['fixture']}")
        return

    result = replay(args.jar.resolve(), cases)
    args.summary.write_text(
        json.dumps(result, indent=2, ensure_ascii=False) + "\n",
        encoding="utf-8",
    )
    for case in result["cases"]:
        print(
            f"{case['row']} fatal={case['fatalErrorCount']} "
            f"invalid_datetime_part={case['invalidDatetimePartCount']} "
            f"quoted_dd_artifact={case['quotedDdPhysicalArtifact']}"
        )
    print(f"summary: {args.summary}")


if __name__ == "__main__":
    main()

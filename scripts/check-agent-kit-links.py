#!/usr/bin/env python3
"""Validate that an agent-kit ZIP is unique, linked, and self-contained."""

from __future__ import annotations

import posixpath
import re
import sys
import urllib.parse
import zipfile
from pathlib import Path


MARKDOWN_LINK = re.compile(r"(?<!!)\[[^\]]*\]\(([^)]+)\)")


def link_destination(raw_destination: str) -> str:
    destination = raw_destination.strip()
    if destination.startswith("<"):
        closing = destination.find(">")
        return destination[1:closing] if closing >= 0 else destination[1:]
    return destination.split(maxsplit=1)[0]


def main() -> int:
    if len(sys.argv) != 2:
        print(f"Usage: {Path(sys.argv[0]).name} <agent-kit.zip>", file=sys.stderr)
        return 2

    archive_path = Path(sys.argv[1])
    failures: list[str] = []

    with zipfile.ZipFile(archive_path) as archive:
        names = archive.namelist()
        duplicate_names = sorted({name for name in names if names.count(name) > 1})
        failures.extend(f"duplicate archive path: {name}" for name in duplicate_names)

        archive_files = {name for name in names if not name.endswith("/")}
        for source_name in sorted(name for name in archive_files if name.endswith(".md")):
            source_text = archive.read(source_name).decode("utf-8")
            for match in MARKDOWN_LINK.finditer(source_text):
                destination = link_destination(match.group(1))
                if not destination or destination.startswith("#"):
                    continue

                parsed = urllib.parse.urlsplit(destination)
                if parsed.scheme or parsed.netloc:
                    if (
                        parsed.netloc.lower() in {"github.com", "www.github.com"}
                        and parsed.path.startswith("/emculturate/pss/")
                        and any(part in {"blob", "tree"} for part in parsed.path.split("/"))
                    ):
                        failures.append(
                            f"{source_name}: repository source link is not "
                            f"self-contained: {destination}"
                        )
                    continue

                relative_path = urllib.parse.unquote(parsed.path)
                if not relative_path:
                    continue
                target_name = posixpath.normpath(
                    posixpath.join(posixpath.dirname(source_name), relative_path)
                )
                if target_name not in archive_files:
                    failures.append(
                        f"{source_name}: relative link target is absent: {destination}"
                    )

    if failures:
        print(f"Agent-kit link validation failed for {archive_path}:", file=sys.stderr)
        for failure in failures:
            print(f"- {failure}", file=sys.stderr)
        return 1

    print(
        f"Agent-kit link validation passed: {len(archive_files)} files, "
        f"{len(names)} unique archive paths."
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

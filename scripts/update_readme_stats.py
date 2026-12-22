#!/usr/bin/env python3
"""Validate catalog/problems.json and check/update summary counters in README.md."""

from __future__ import annotations

import argparse
import json
import sys
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
CATALOG_PATH = ROOT / "catalog" / "problems.json"
README_PATH = ROOT / "README.md"

REQUIRED_FIELDS = {
    "id",
    "title",
    "domain",
    "field",
    "year_posed",
    "math_status",
    "lean_status",
    "dossier_status",
    "summary",
}

VALID_MATH_STATUSES = {
    "Proved",
    "Disproved",
    "Partially Resolved",
    "Claimed (Under Review)",
    "Open",
}

VALID_LEAN_STATUSES = {
    "Verified (Lean 4)",
    "Statement & Lemmas",
    "External Lean 4 Available",
    "In Progress",
    "Not Started",
}

VALID_DOSSIER_STATUSES = {
    "Complete",
    "Planned",
}


def validate_catalog(problems: list[dict]) -> list[str]:
    errors: list[str] = []
    seen_ids: set[str] = set()

    for idx, entry in enumerate(problems):
        missing = REQUIRED_FIELDS - set(entry.keys())
        if missing:
            errors.append(f"Entry #{idx} missing required fields: {sorted(missing)}")
            continue

        pid = entry["id"]
        if pid in seen_ids:
            errors.append(f"Duplicate problem id: {pid}")
        seen_ids.add(pid)

        if entry["math_status"] not in VALID_MATH_STATUSES:
            errors.append(f"{pid}: invalid math_status '{entry['math_status']}'")
        if entry["lean_status"] not in VALID_LEAN_STATUSES:
            errors.append(f"{pid}: invalid lean_status '{entry['lean_status']}'")
        if entry["dossier_status"] not in VALID_DOSSIER_STATUSES:
            errors.append(f"{pid}: invalid dossier_status '{entry['dossier_status']}'")

        if entry["dossier_status"] == "Complete":
            dossier_md = ROOT / "problems" / pid / "README.md"
            dossier_meta = ROOT / "problems" / pid / "metadata.json"
            if not dossier_md.exists():
                errors.append(f"{pid}: marked Complete but missing {dossier_md.relative_to(ROOT)}")
            if not dossier_meta.exists():
                errors.append(f"{pid}: marked Complete but missing {dossier_meta.relative_to(ROOT)}")

        lean_module = entry.get("lean_module")
        if lean_module:
            lean_file = ROOT / (lean_module.replace(".", "/") + ".lean")
            if not lean_file.exists():
                errors.append(f"{pid}: lean_module '{lean_module}' missing file {lean_file.relative_to(ROOT)}")

    return errors


def main() -> int:
    parser = argparse.ArgumentParser(description="Validate catalog/problems.json.")
    parser.add_argument("--check", action="store_true", help="Validate catalog and print summary stats.")
    args = parser.parse_args()

    if not CATALOG_PATH.exists():
        print(f"ERROR: {CATALOG_PATH} not found.", file=sys.stderr)
        return 1

    data = json.loads(CATALOG_PATH.read_text(encoding="utf-8"))
    problems = data.get("problems", [])
    errors = validate_catalog(problems)

    if errors:
        print("Catalog validation FAILED:", file=sys.stderr)
        for err in errors:
            print(f"  - {err}", file=sys.stderr)
        return 1

    math_counts = Counter(p["math_status"] for p in problems)
    domain_counts = Counter(p["domain"] for p in problems)
    dossier_counts = Counter(p["dossier_status"] for p in problems)
    lean_counts = Counter(p["lean_status"] for p in problems)

    print(f"Catalog validation PASSED ({len(problems)} problems).")
    print("  Domains:         ", dict(domain_counts))
    print("  Math statuses:   ", dict(math_counts))
    print("  Lean statuses:   ", dict(lean_counts))
    print("  Dossier statuses:", dict(dossier_counts))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

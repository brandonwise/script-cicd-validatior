#!/usr/bin/env python3
"""
Custom OSQuery linter: Enforces org-specific rules on .osquery files.
- Forbids SELECT *
- Requires LIMIT clause
- Warns on use of certain tables (example: processes, users)
Usage: python queries/osquery_custom_check.py queries/
"""
import sys
import re
import glob
import os

FORBIDDEN_PATTERNS = [
    (re.compile(r"SELECT\s+\*", re.IGNORECASE), "Do not use SELECT *; specify columns explicitly."),
]
REQUIRED_PATTERNS = [
    (re.compile(r"LIMIT\s+\d+", re.IGNORECASE), "Each query must have a LIMIT clause."),
]
WARN_TABLES = [
    "processes", "users"
]

def check_file(filepath):
    errors = []
    warnings = []
    with open(filepath, "r") as f:
        content = f.read()
        for pat, msg in FORBIDDEN_PATTERNS:
            if pat.search(content):
                errors.append(f"[ERROR] {filepath}: {msg}")
        for pat, msg in REQUIRED_PATTERNS:
            if not pat.search(content):
                errors.append(f"[ERROR] {filepath}: {msg}")
        for table in WARN_TABLES:
            if re.search(rf"FROM\s+{table}\b", content, re.IGNORECASE):
                warnings.append(f"[WARN] {filepath}: Usage of table '{table}' should be reviewed.")
    return errors, warnings

def main():
    if len(sys.argv) < 2:
        print("Usage: python osquery_custom_check.py <directory>")
        sys.exit(1)
    base = sys.argv[1]
    files = glob.glob(os.path.join(base, "**/*.osquery"), recursive=True)
    any_error = False
    for f in files:
        errors, warnings = check_file(f)
        for e in errors:
            print(e)
        for w in warnings:
            print(w)
        if errors:
            any_error = True
    if any_error:
        sys.exit(2)

if __name__ == "__main__":
    main()

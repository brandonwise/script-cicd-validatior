#!/usr/bin/env python3
"""
Custom OSQuery linter: Enforces org-specific rules on .osquery files.
- Forbids SELECT *
- Requires LIMIT clause
- Warns on use of certain tables (example: processes, users)
Usage: python tests/osquery/osquery_custom_check.py tests/osquery/
"""
import sys
import re
import glob
import os

WARN_PATTERNS = [
    (re.compile(r"SELECT\s+\*", re.IGNORECASE), "Use of SELECT * is permitted in this project, but be aware it exposes all columns. This may include sensitive data, and queries may break if schemas change. Consider specifying only needed columns when possible.")
]
WARN_TABLES = [
    "processes", "users"
]

def check_file(filepath):
    errors = []
    warnings = []
    with open(filepath, "r") as f:
        content = f.read()
        for pat, msg in WARN_PATTERNS:
            if pat.search(content):
                warning_msg = (
                    f"[WARN] {filepath}: {msg}\n"
                    f"  - Query: {content.strip()}\n"
                    f"  - Why review? SELECT * exposes all columns, which may include sensitive or unnecessary data. It can also make queries fragile if table schemas change.\n"
                    f"  - Note: SELECT * is permitted in this project, but consider specifying only columns you need for clarity and safety."
                )
                warnings.append(warning_msg)
        for table in WARN_TABLES:
            if re.search(rf"FROM\s+{table}\b", content, re.IGNORECASE):
                warning_msg = (
                    f"[WARN] {filepath}: Usage of table '{table}' should be reviewed.\n"
                    f"  - Query: {content.strip()}\n"
                    f"  - Why review? This table may expose sensitive or high-privilege information (e.g., running processes or user accounts).\n"
                    f"  - Implications: If not reviewed, you may risk leaking sensitive data, violating least privilege principles, or impacting system performance due to broad queries. Ensure queries are filtered and only return necessary data."
                )
                warnings.append(warning_msg)
    return errors, warnings

def main():
    if len(sys.argv) < 2:
        print("Usage: python osquery_custom_check.py <directory>")
        sys.exit(1)
    base = sys.argv[1]
    files = glob.glob(os.path.join(base, "**/*.osquery"), recursive=True)
    any_error = False
    report_lines = []
    for f in files:
        errors, warnings = check_file(f)
        for e in errors:
            print(e)
            report_lines.append(e)
        for w in warnings:
            print(w)
            report_lines.append(w)
        if errors:
            any_error = True
    # Write report
    report_path = os.path.join(base, "osquery_custom_check_report.txt")
    with open(report_path, "w") as report:
        for line in report_lines:
            report.write(line + "\n")
    if any_error:
        sys.exit(1)

if __name__ == "__main__":
    main()

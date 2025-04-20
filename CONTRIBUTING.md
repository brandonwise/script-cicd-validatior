# Contributing to script-cicd-validatior

Thank you for your interest in contributing scripts to this repository!

## What Can You Submit?
- PowerShell, Python, Bash, and Zsh scripts that are useful, safe, and follow best practices.

## Local Testing

To test your scripts locally before pushing, use the provided Makefile. Run:

```
make setup
make lint-all
```

This will check Python, PowerShell, and Shell scripts using the appropriate tools. **All checks will run, and you will see actionable feedback for each script type.**

### How to Interpret Output
- Each tool prints a header (e.g., `========== PYTHON: Ruff (format check, with diff) ==========`).
- If a file needs formatting, a diff will be shown so you can see exactly what to fix.
- Linters and security tools will print warnings/errors with file names and line numbers.
- Even if one check fails, all others will still run, so you always see all issues.

**Example Output:**
```
========== PYTHON: Ruff (format check, with diff) ==========
--- tests/python/bad_script.py
+++ tests/python/bad_script.py
@@ ... diff output ...
Would reformat: tests/python/bad_script.py
1 file would be reformatted
========== SHELL: ShellCheck ==========
tests/shell/bad_script.sh: line 2: SC2086: Double quote to prevent globbing and word splitting.
...
```

**What to do:**
- Read the output, fix the reported issues in your scripts, and re-run `make lint-all` until everything passes.
- The same checks and output will be shown in GitHub Actions when you open a pull request.

## Requirements for All Scripts
- **Follow language-specific best practices** (see links below).
- **Pass all automated checks** (linting, formatting, static analysis, security, style, and shell validation).
- **No hardcoded secrets, credentials, or dangerous commands** (e.g., `rm -rf /`).
- **Scripts must be placed in the correct directory and use appropriate file extensions.**
- **Include a brief header comment** describing the script's purpose and usage.

## Automated Checks
All scripts are validated automatically via GitHub Actions for:
- PowerShell: PSScriptAnalyzer
- Python: Ruff, Pylint, Bandit
- Shell: ShellCheck, shfmt
- Secret scanning (if enabled)

## How to Contribute
1. Fork the repository and create a new branch.
2. Add your script(s) and update documentation if needed.
3. Ensure your code passes all checks locally (see below).
4. Open a pull request (PR) to the `main` branch.
5. Address any automated review feedback.

## Running Checks Locally
- Install [pre-commit](https://pre-commit.com/) and run `pre-commit install` to enable hooks (if configured).
- Run linters and formatters locally before pushing.

## Best Practice References
- [PowerShell Best Practices](https://docs.microsoft.com/en-us/powershell/scripting/dev-cross-plat/best-practices)
- [Python Style Guide (PEP 8)](https://www.python.org/dev/peps/pep-0008/)
- [Shell Script Guidelines](https://google.github.io/styleguide/shellguide.html)

## Code of Conduct
Please be respectful and constructive in all communications.

## License
By contributing, you agree that your submissions are licensed under the MIT License.

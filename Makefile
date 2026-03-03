# Makefile for local script validation
# NOTE: Python tools are managed with pipenv. Run 'make setup' first, then use 'make lint-all' or other targets.

.PHONY: setup lint-python lint-powershell lint-shell lint-all

setup:
	pipenv install --dev

lint-python:
	@echo "========== PYTHON: Ruff (lint) =========="
	pipenv run ruff check tests/python/
	@echo "========== PYTHON: Ruff (format check, with diff) =========="
	pipenv run ruff format --diff --check tests/python/
	@echo "========== PYTHON: Pylint =========="
	pipenv run pylint tests/python/*.py || true
	@echo "========== PYTHON: Bandit =========="
	pipenv run bandit -r tests/python/

lint-powershell:
	@echo "========== POWERSHELL: PSScriptAnalyzer =========="
	pwsh -Command "Invoke-ScriptAnalyzer -Path tests/powershell -Recurse -Settings ./PSScriptAnalyzerSettings.psd1 -ReportSummary"

lint-shell:
	@echo "========== SHELL: ShellCheck =========="
	find tests/shell -type f -name '*.sh' -print0 | xargs -0 shellcheck --rcfile=.shellcheckrc || true
	@echo "========== SHELL: shfmt (format check, with diff) =========="
	find tests/shell -type f -name '*.sh' -print0 | xargs -0 shfmt -d

lint-all:
	-$(MAKE) lint-python
	-$(MAKE) lint-powershell
	-$(MAKE) lint-shell
	-$(MAKE) lint-osquery

# OSQuery validation: syntax and style
lint-osquery:
	@echo "========== OSQUERY: Syntax Check =========="
	@for f in $(find tests/osquery -type f -name '*.osquery'); do \
		echo "Checking $$f..."; \
		osqueryi < "$$f" || echo "Syntax error in $$f"; \
	done
	@echo "========== OSQUERY: SQLFluff Lint =========="
	pipenv run sqlfluff lint --dialect sqlite tests/osquery/ || true
	@echo "========== OSQUERY: Custom Org Checks =========="
	pipenv run python tests/osquery/osquery_custom_check.py tests/osquery/

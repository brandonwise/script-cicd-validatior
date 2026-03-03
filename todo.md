# Implementing the Script Validation Framework via AI Agent

This guide outlines the steps to implement the automated script validation framework for PowerShell, Python, and Shell scripts in a GitHub repository using an AI coding agent. Each step provides specific instructions for the agent.


## Phase 1: Initial Setup & Workflow Foundation

### [x] Step 1: Create the GitHub Actions Workflow File (Completed)
> **Status:** Directory structure and empty workflow file created.

* **Goal:** Create the basic directory structure and empty workflow file for GitHub Actions.
* **AI Instructions:**
    1.  "In the root of the repository, create a directory named `.github` if it doesn't exist."
    2.  "Inside the `.github` directory, create another directory named `workflows` if it doesn't exist."
    3.  "Inside the `.github/workflows` directory, create a new file named `script-validation.yml`."

* **Expected Outcome:** An empty file at `.github/workflows/script-validation.yml`.

### [x] Step 2: Define Workflow Trigger and Initial Job Structure (Completed)
> **Status:** Workflow triggers on PRs to main with a basic validate job.

* **Goal:** Set up the workflow to trigger on pull requests and define the main job structure.
* **AI Instructions:**
    1.  "Open the file `.github/workflows/script-validation.yml`."
    2.  "Add the following YAML content to define the workflow name, trigger, and a basic job structure:"
        ```yaml
        name: Script Validation

        on:
          pull_request:
            branches: [ main ] # Or your default branch name

        jobs:
          validate:
            name: Validate Scripts
            runs-on: ubuntu-latest # Use a standard Linux runner
            steps:
              - name: Checkout Code
                uses: actions/checkout@v4 # Fetches the code of the PR
        ```
* **Expected Outcome:** The `script-validation.yml` file contains the basic workflow structure triggering on PRs to `main`.

### [x] Step 3: Set Workflow Permissions (Completed)
> **Status:** Permissions block added for least privilege and PR comments.

* **Goal:** Define the permissions for the `GITHUB_TOKEN` used by the workflow, following the principle of least privilege. Some actions might need specific write permissions (like commenting on PRs).
* **AI Instructions:**
    1.  "Open the file `.github/workflows/script-validation.yml`."
    2.  "Add the `permissions` block at the top level (same level as `name` and `on`) to define token permissions. Start with read-only and add write permissions only if specific actions require them later (e.g., for PR comments)."
        ```yaml
        name: Script Validation

        # Add permissions block here
        permissions:
          contents: read      # Default: read access to code
          pull-requests: write # Needed for actions that comment on PRs (like devblackops/psscriptanalyzer)
                              # Add other permissions if needed by specific actions

        on:
          pull_request:
            branches: [ main ]

        jobs:
          # ... (rest of the workflow)
        ```
* **Expected Outcome:** The workflow file includes the `permissions` block specifying token scopes.

---

## Phase 2: PowerShell Validation

### [x] Step 4: Create PSScriptAnalyzer Configuration File (Completed)
> **Status:** PSScriptAnalyzerSettings.psd1 created with recommended defaults.

* **Goal:** Define custom rules and settings for PowerShell script analysis.
* **AI Instructions:**
    1.  "In the root of the repository, create a file named `PSScriptAnalyzerSettings.psd1`."
    2.  "Add the following example content to the file. We will customize the rules later if needed. This example sets severity levels:"
        ```powershell
        # PSScriptAnalyzerSettings.psd1
        @{
            # Define rule severity overrides if needed
            Severity = @(
                'Error',
                'Warning'
                # 'Information' # Usually too noisy for CI
            )

            # Exclude specific rules if necessary
            ExcludeRules = @(
                'PSAvoidUsingCmdletAliases' # Example: If you decide to allow aliases
            )

            # Include specific rules if necessary (if using ExcludeRules extensively)
            # IncludeRules = @()

            # Specify rules to include/exclude by tag (e.g., 'Security')
            # IncludeRuleSets = @('PSGallery') # Example ruleset

            # Recurse into subdirectories? (Handled by action/command usually)
        }
        ```
    3.  "Commit this file to the repository."
* **Expected Outcome:** A `PSScriptAnalyzerSettings.psd1` file exists in the repository root.

### [x] Step 5: Add PowerShell Validation Steps to Workflow (Completed)
> **Status:** PSScriptAnalyzer steps added to workflow.

* **Goal:** Integrate PSScriptAnalyzer checks into the GitHub Actions workflow.
* **AI Instructions:**
    1.  "Open the file `.github/workflows/script-validation.yml`."
    2.  "Inside the `steps:` list of the `validate` job (after the 'Checkout Code' step), add the following steps to run PSScriptAnalyzer:"
        ```yaml
            # ... (checkout step) ...

            - name: Run PSScriptAnalyzer
              uses: microsoft/psscriptanalyzer-action@v1.1 # Use Microsoft's official action
              with:
                # Path to your PowerShell scripts. Adjust as needed.
                path: './path/to/your/powershell/scripts'
                recurse: true
                # Reference the settings file if you created one
                settings: './PSScriptAnalyzerSettings.psd1'
                # Fail the workflow step if Warnings or Errors are found
                failOnSeverity: Warning
                # Output format, useful for integrating with GitHub Security tab
                output: results.sarif

            # Optional: Upload SARIF results to GitHub Security tab
            - name: Upload PSScriptAnalyzer SARIF
              if: success() || failure() # Run even if the previous step failed
              uses: github/codeql-action/upload-sarif@v3
              with:
                sarif_file: results.sarif
        ```
    3.  "Ensure the `path` variable points to the directory containing your PowerShell scripts."
* **Expected Outcome:** The workflow YAML includes steps to execute PSScriptAnalyzer on PowerShell files during a PR check.

---

## Phase 3: Python Validation

### [x] Step 6: Add Python Setup to Workflow (Completed)
> **Status:** Python 3.11 setup and pip caching added to workflow.

* **Goal:** Ensure the correct Python version is available on the runner.
* **AI Instructions:**
    1.  "Open the file `.github/workflows/script-validation.yml`."
    2.  "Inside the `steps:` list of the `validate` job, add a step *before* any Python tool steps:"
        ```yaml
            # ... (checkout step) ...

            - name: Set up Python
              uses: actions/setup-python@v5
              with:
                python-version: '3.11' # Specify your desired Python version
                cache: 'pip' # Cache pip dependencies

            # ... (PowerShell steps) ...
        ```
* **Expected Outcome:** The workflow includes a step to set up the specified Python version.

### [x] Step 7: Create Python Configuration Files (`.pylintrc`, `pyproject.toml`) (Completed)
> **Status:** .pylintrc and pyproject.toml created with basic configuration.

* **Goal:** Create configuration files for Python tools to ensure consistent behavior.
* **AI Instructions:**
    1.  "In the repository root, create a file named `.pylintrc` for Pylint configuration. Add basic Pylint configuration (can be customized later):"
        ```ini
        # .pylintrc
        [MESSAGES CONTROL]
        # Disable specific messages if needed, e.g., C0114 (missing-module-docstring)
        disable=C0114,C0115,C0116,R0903,W0718

        [REPORTS]
        # Set fail-under score if desired (e.g., fail if score < 8.0)
        fail-under=8.0
        ```
    2.  "In the repository root, create or modify the `pyproject.toml` file for Black, Flake8 (or Ruff) configuration:"
        ```toml
        # pyproject.toml

        [tool.black]
        line-length = 88
        target-version = ['py311'] # Match your Python version

        [tool.flake8]
        max-line-length = 88
        extend-ignore = "E203,W503" # Example ignores (E203 conflicts with Black)
        # Add flake8 plugins if used, e.g., flake8-bugbear

        # OR use Ruff (recommended for speed and integration)
        [tool.ruff]
        line-length = 88
        select = ["E", "F", "W", "I", "N", "UP", "B", "A", "C4"] # Select rule sets (like flake8 + isort + pyupgrade + more)
        ignore = ["E203", "E501"] # Example ignores
        target-version = "py311"

        [tool.ruff.format]
        quote-style = "double"
        ```
    3.  "Commit these configuration files."
* **Expected Outcome:** `.pylintrc` and `pyproject.toml` files exist in the repository root with basic configurations.

### [x] Step 8: Add Python Linting/Formatting Steps (Ruff) (Completed)
> **Status:** Ruff lint/format steps added to workflow.

* **Goal:** Add steps to check Python code style and formatting. Using Ruff is often preferred now.
* **AI Instructions:**
    1.  "Open the file `.github/workflows/script-validation.yml`."
    2.  "Inside the `steps:` list of the `validate` job (after 'Set up Python'), add steps to install and run the tools:"
        ```yaml
            # ... (Set up Python step) ...

            - name: Install Python dependencies
              run: pip install ruff pylint bandit # Install Ruff (includes formatter & linter), Pylint, Bandit

            - name: Lint and Format Check with Ruff
              run: |
                ruff check ./path/to/your/python/scripts --output-format=github
                ruff format --check ./path/to/your/python/scripts
              # Note: Ruff combines Flake8, Black check, isort, etc.

            # --- OR (If not using Ruff for linting/formatting) ---
            # - name: Lint with Flake8
            #   run: flake8 ./path/to/your/python/scripts
            # - name: Check Formatting with Black
            #   run: black --check ./path/to/your/python/scripts
            # -----------------------------------------------------

            # ... (PowerShell steps) ...
        ```
    3.  "Ensure the paths point to your Python code directories."
* **Expected Outcome:** Workflow includes steps to install and run Ruff (or Flake8/Black) for Python linting/formatting checks.

### [x] Step 9: Add Python Static Analysis Step (Pylint) (Completed)
> **Status:** Pylint step added to workflow.

* **Goal:** Add Pylint for deeper static analysis.
* **AI Instructions:**
    1.  "Open the file `.github/workflows/script-validation.yml`."
    2.  "Inside the `steps:` list (after the Python linting/formatting steps), add the step to run Pylint:"
        ```yaml
            # ... (Install Python dependencies step) ...
            # ... (Ruff/Flake8/Black steps) ...

            - name: Static Analysis with Pylint
              run: pylint ./path/to/your/python/scripts # Uses .pylintrc config

            # ... (PowerShell steps) ...
        ```
    3.  "Ensure the path points to your Python code directories."
* **Expected Outcome:** Workflow includes a step to run Pylint.

### [x] Step 10: Add Python Security Scanning Step (Bandit) (Completed)
> **Status:** Bandit security scan step added to workflow.

* **Goal:** Add Bandit for security-specific static analysis.
* **AI Instructions:**
    1.  "Open the file `.github/workflows/script-validation.yml`."
    2.  "Inside the `steps:` list (after the Pylint step), add the step to run Bandit:"
        ```yaml
            # ... (Install Python dependencies step) ...
            # ... (Ruff/Flake8/Black steps) ...
            # ... (Pylint step) ...

            - name: Security Scan with Bandit
              run: bandit -r ./path/to/your/python/scripts -f screen -ll # -ll shows medium+ confidence/severity

            # ... (PowerShell steps) ...
        ```
    3.  "Ensure the path points to your Python code directories."
* **Expected Outcome:** Workflow includes a step to run Bandit for security checks.

---

## Phase 4: Shell Script Validation

### [x] Step 11: Add Shell Tool Installation to Workflow (Completed)
> **Status:** ShellCheck and shfmt installed in workflow.

* **Goal:** Ensure ShellCheck and shfmt are installed on the runner.
* **AI Instructions:**
    1.  "Open the file `.github/workflows/script-validation.yml`."
    2.  "Inside the `steps:` list (usually placed early, e.g., after checkout), add a step to install ShellCheck and shfmt:"
        ```yaml
            # ... (Checkout Code step) ...

            - name: Install Shell Tools
              run: |
                sudo apt-get update
                sudo apt-get install -y shellcheck shfmt

            # ... (Set up Python step) ...
            # ... (Other steps) ...
        ```
* **Expected Outcome:** Workflow includes a step to install necessary shell validation tools.

### [x] Step 12: Create ShellCheck Configuration File (`.shellcheckrc`) (Completed)
> **Status:** .shellcheckrc created with sample rule disables.

* **Goal:** Define custom settings or disable specific ShellCheck warnings.
* **AI Instructions:**
    1.  "In the repository root, create a file named `.shellcheckrc`."
    2.  "Add example content to disable a specific check (e.g., SC2034 - unused variable):"
        ```sh
        # .shellcheckrc
        # Disable specific checks globally
        disable=SC2034
        ```
    3.  "Commit this file."
* **Expected Outcome:** A `.shellcheckrc` file exists in the repository root.

### Step 13: Add Shell Linting Step (ShellCheck)

* **Goal:** Integrate ShellCheck linting into the workflow.
* **AI Instructions:**
    1.  "Open the file `.github/workflows/script-validation.yml`."
    2.  "Inside the `steps:` list (after 'Install Shell Tools'), add a step to run ShellCheck. You can use a marketplace action or run it directly:"
        ```yaml
            # ... (Install Shell Tools step) ...

            # Option 1: Using Marketplace Action (easier setup)
            - name: Lint Shell Scripts with ShellCheck (Action)
              uses: ludeeus/action-shellcheck@master
              with:
                scandir: './path/to/your/shell/scripts' # Directory to scan
                severity: warning # Fail on style, info, warning, error

            # Option 2: Running ShellCheck Directly (more control)
            # - name: Lint Shell Scripts with ShellCheck (Direct)
            #   run: |
            #     find ./path/to/your/shell/scripts -name '*.sh' -print0 | xargs -0 shellcheck -x
            #   # The '-x' flag ensures external sources are followed.
            #   # Shellcheck uses .shellcheckrc automatically if present.

            # ... (Other steps) ...
        ```
    3.  "Choose one option (Action or Direct) and ensure the path points to your shell scripts."
* **Expected Outcome:** Workflow includes a step to run ShellCheck on shell scripts.

### Step 14: Add Shell Formatting Step (shfmt)

* **Goal:** Check shell script formatting consistency.
* **AI Instructions:**
    1.  "Open the file `.github/workflows/script-validation.yml`."
    2.  "Inside the `steps:` list (after the ShellCheck step), add a step to run shfmt in check mode:"
        ```yaml
            # ... (Install Shell Tools step) ...
            # ... (ShellCheck step) ...

            - name: Check Shell Script Formatting with shfmt
              run: |
                find ./path/to/your/shell/scripts -name '*.sh' -print0 | xargs -0 shfmt -d
              # The '-d' flag displays diffs for incorrectly formatted files and fails if any exist.

            # ... (Other steps) ...
        ```
    3.  "Ensure the path points to your shell scripts."
* **Expected Outcome:** Workflow includes a step to check shell script formatting using shfmt.

---

## Phase 5: Supporting Elements & Testing

### Step 15: Create Contribution Guidelines (`CONTRIBUTING.md`)

* **Goal:** Inform contributors about the standards and checks in place.
* **AI Instructions:**
    1.  "In the repository root (or `.github/` directory), create a file named `CONTRIBUTING.md`."
    2.  "Add content explaining the contribution process, coding standards for each language, and how to run checks locally. Include links to the configuration files (`PSScriptAnalyzerSettings.psd1`, `.pylintrc`, `pyproject.toml`, `.shellcheckrc`). Here is a basic template:"
        ```markdown
        # Contributing Guidelines

        Thank you for your interest in contributing! Please follow these guidelines to ensure a smooth process.

        ## Getting Started

        * Fork the repository and create a new branch for your feature or bug fix.
        * Ensure your code adheres to the standards outlined below.
        * Run linters and tests locally before submitting a pull request.
        * Submit a pull request with a clear description of your changes.

        ## Coding Standards

        ### PowerShell
        * Follow standard PowerShell best practices (e.g., Approved Verbs, Parameter Validation).
        * Adhere to rules defined in `PSScriptAnalyzerSettings.psd1`.
        * Run locally: `Invoke-ScriptAnalyzer -Path <YourScript.ps1> -Settings ./PSScriptAnalyzerSettings.psd1`

        ### Python
        * Follow PEP 8 style guidelines.
        * Code is formatted using Black/Ruff (see `pyproject.toml`).
        * Code passes Pylint checks (see `.pylintrc`).
        * Code passes Bandit security checks.
        * Run locally: `ruff check .`, `ruff format --check .`, `pylint <your_module>`, `bandit -r .`

        ### Shell (Bash/Zsh)
        * Write robust and portable shell scripts.
        * Code passes ShellCheck linting (see `.shellcheckrc`).
        * Code is formatted using shfmt.
        * Run locally: `shellcheck <your_script.sh>`, `shfmt -d <your_script.sh>`

        ## Pull Request Checks

        All pull requests will automatically trigger a GitHub Actions workflow (`.github/workflows/script-validation.yml`) that runs the linters, formatters, and security scanners mentioned above. Your PR must pass these checks before it can be merged.

        ```
    3.  "Commit this file."
* **Expected Outcome:** A `CONTRIBUTING.md` file exists explaining the contribution process and checks.

### Step 16: Add Secret Scanning (Optional)

* **Goal:** Detect accidentally committed secrets.
* **AI Instructions:**
    1.  "Enable GitHub's built-in secret scanning in the repository settings under 'Code security and analysis'."
    2.  "Alternatively, add a secret scanning tool like `gitleaks` to the workflow:"
        * "Open `.github/workflows/script-validation.yml`."
        * "Add a step to run `gitleaks` (requires separate setup/license for some features):"
            ```yaml
                # ... (Other steps) ...

                - name: Run Gitleaks Secret Scanner
                  uses: gitleaks/gitleaks-action@v2
                  env:
                    GITHUB_TOKEN: ${{ secrets.GITHUB_TOKEN }}
                    # GITLEAKS_LICENSE: ${{ secrets.GITLEAKS_LICENSE }} # If using licensed version
            ```
* **Expected Outcome:** Secret scanning is active either via GitHub settings or a workflow step.

### Step 17: Test the Workflow with a Sample Pull Request

* **Goal:** Verify the entire workflow runs correctly and catches expected issues.
* **AI Instructions:**
    1.  "Create a new branch in the repository."
    2.  "Add or modify a script file (e.g., a Python file) intentionally introducing a style error (like violating PEP 8) or a Pylint warning that should be caught based on your configurations."
    3.  "Commit the change to the new branch."
    4.  "Push the branch to GitHub."
    5.  "Open a pull request from the new branch targeting your `main` branch."
    6.  "Observe the 'Checks' tab on the pull request page. Verify that the 'Script Validation' workflow runs."
    7.  "Confirm that the workflow fails at the expected step (e.g., the Pylint step) due to the introduced error."
    8.  "Fix the error in the branch, commit, and push again. Verify the workflow now passes."
* **Expected Outcome:** Confirmation that the workflow triggers, runs all checks, fails when expected, and passes when code is compliant.

### Step 18: Set up Pre-commit Hooks (Optional but Recommended)

* **Goal:** Allow contributors to run checks automatically before committing locally.
* **AI Instructions:**
    1.  "Add `pre-commit` to your Python project's development dependencies (e.g., in `requirements-dev.txt` or `pyproject.toml`)."
    2.  "Create a `.pre-commit-config.yaml` file in the repository root."
    3.  "Configure hooks for the linters and formatters (Ruff, Black, ShellCheck, shfmt, etc.) in `.pre-commit-config.yaml`. Example:"
        ```yaml
        # .pre-commit-config.yaml
        repos:
        - repo: [https://github.com/pre-commit/pre-commit-hooks](https://github.com/pre-commit/pre-commit-hooks)
          rev: v4.6.0
          hooks:
          - id: check-yaml
          - id: end-of-file-fixer
          - id: trailing-whitespace
        - repo: [https://github.com/astral-sh/ruff-pre-commit](https://github.com/astral-sh/ruff-pre-commit)
          rev: 'v0.4.4' # Use latest Ruff version
          hooks:
          - id: ruff
            args: [--fix, --exit-non-zero-on-fix]
          - id: ruff-format
        # Add hooks for shellcheck, shfmt if desired
        # - repo: [https://github.com/shellcheck-py/shellcheck-py](https://github.com/shellcheck-py/shellcheck-py)
        #   rev: v0.10.0.1
        #   hooks:
        #   - id: shellcheck
        # - repo: [https://github.com/shellcheck-py/shfmt-py](https://github.com/shellcheck-py/shfmt-py)
        #   rev: v3.8.0.1
        #   hooks:
        #   - id: shfmt
        ```
    4.  "Instruct contributors in `CONTRIBUTING.md` to install pre-commit (`pip install pre-commit`) and run `pre-commit install` in their local clone."
* **Expected Outcome:** A `.pre-commit-config.yaml` file exists, and `CONTRIBUTING.md` includes instructions for using pre-commit hooks.

---

## Additional Recommendations

To further strengthen the automation, safety, and maintainability of script contributions, consider implementing the following enhancements:

### Dependency and Supply Chain Security
- **Python**: Integrate tools like `pip-audit` or `safety` to check for vulnerabilities in dependencies.
- **Shell/PowerShell**: Scan for unsafe uses of `curl`, `wget`, or `Invoke-WebRequest` without checksum verification.

### Automated Testing
- Require or encourage contributors to include tests for scripts (where applicable).
- Integrate test runners (e.g., `pytest` for Python, `bats` for shell) into the workflow.

### Code Coverage Reporting
- For Python, use `coverage.py` to measure and report test coverage.

### Enforce File Naming and Location Conventions
- Add checks to ensure scripts are placed in the correct directories and follow naming conventions (e.g., no spaces, correct extensions).

### License and Copyright Checks
- Automatically check that scripts include the correct license header, if required.

### Dangerous Pattern Detection
- Use regex or tools to flag potentially dangerous patterns (e.g., `rm -rf /`, use of hardcoded credentials, etc.).

### Pull Request Template
- Add a `.github/pull_request_template.md` to prompt contributors for context, script purpose, and testing performed.

### Automated Reviewer Assignment
- Use `CODEOWNERS` or bots to auto-assign reviewers for PRs that touch script directories.

### Enhanced Secret Scanning
- Consider using multiple secret scanning tools or custom regexes for your environment.

---

## Conclusion

Following these steps with your AI agent will establish a comprehensive, automated framework for validating script contributions, enhancing code quality, consistency, and security in your repository. Remember to adjust paths and configurations specific to your project structure.

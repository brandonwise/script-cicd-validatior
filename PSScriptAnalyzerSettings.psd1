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
}

(Get-ChildItem Env: | Select-Object -Property Name, Value | ForEach-Object { "$($_.Name)=$($_.Value)" }) -join ' | '


$scopes = @("MachinePolicy", "UserPolicy", "Process", "CurrentUser", "LocalMachine")
      foreach ($scope in $scopes) {
      $policy = Get-ExecutionPolicy -Scope $scope
      $bitness = if ($env:PROCESSOR_ARCHITECTURE -eq "AMD64") { 64 } else { 32 }
      Write-Output "$bitness|$scope|$policy"
      }
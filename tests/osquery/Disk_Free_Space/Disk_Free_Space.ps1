$drives = Get-PSDrive -PSProvider FileSystem
foreach ($drive in $drives) {
   $freeSpaceGB = [math]::round($drive.Free / 1GB, 2)
   Write-Output "$($drive.Name): $freeSpaceGB GB"
}
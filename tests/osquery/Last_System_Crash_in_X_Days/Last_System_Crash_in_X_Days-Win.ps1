$event = Get-WinEvent -FilterHashtable @{LogName='System'; Id=1001} -MaxEvents 1 -ErrorAction SilentlyContinue
 
if ($event) {
  $event.TimeCreated.ToString("yyyy-MM-dd")
} else {
   "N/A"
}
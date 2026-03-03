$event = Get-WinEvent -FilterHashtable @{LogName='System'; Id=1001} -MaxEvents 1 -ErrorAction SilentlyContinue

if ($event) {
    $event.TimeCreated.ToString("M/d/yyyy")
} else {
    "No crash events found"
}

# IT Arsenal PowerShell Toolkit
# List automatic Windows services not in the Running state. Read-only. Not every result indicates a fault.
Get-CimInstance Win32_Service | Where-Object {$_.StartMode -eq 'Auto' -and $_.State -ne 'Running'} | Select-Object Name,DisplayName,State,StartMode | Format-Table -AutoSize

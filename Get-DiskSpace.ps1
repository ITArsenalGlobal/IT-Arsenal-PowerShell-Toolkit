# IT Arsenal PowerShell Toolkit
# Report free space on local fixed logical disks. Read-only.
Get-CimInstance Win32_LogicalDisk -Filter 'DriveType=3' | Where-Object {$_.Size -gt 0} | Select-Object DeviceID,@{N='FreeGB';E={[math]::Round($_.FreeSpace/1GB,2)}},@{N='FreePercent';E={[math]::Round($_.FreeSpace/$_.Size*100,2)}} | Format-Table

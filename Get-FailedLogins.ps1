# IT Arsenal PowerShell Toolkit
# Read up to 20 recent local Security log events (4625) from the last 24 hours. Requires Security log access. Do not share private event data.
Get-WinEvent -FilterHashtable @{LogName='Security';Id=4625;StartTime=(Get-Date).AddHours(-24)} -MaxEvents 20 | Select-Object TimeCreated,Id,MachineName | Format-Table -AutoSize

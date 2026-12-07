# IT Arsenal PowerShell Toolkit

Practical, read-only PowerShell diagnostics for system administrators, Help Desk and IT security professionals.

[Русская версия](README-RU.md) · [English Telegram — IT Arsenal](https://t.me/ITArsenalGlobal) · [Русский Telegram — Системный Код | IT](https://t.me/SystemCodeIT)

## Toolkit

| Script | Purpose | Output |
| --- | --- | --- |
| [Get-DiskSpace.ps1](Get-DiskSpace.ps1) | Inspect local fixed logical disks | Drive, free space in GiB, free percentage |
| [Get-AutomaticServices.ps1](Get-AutomaticServices.ps1) | Find automatic services not currently running | Name, display name, state, startup mode |
| [Get-FailedLogins.ps1](Get-FailedLogins.ps1) | Inspect recent failed Windows logons (4625) | Up to 20 events from the past 24 hours |

## Quick start

Download the repository using **Code → Download ZIP**, extract it, and open PowerShell in the extracted folder. Review the scripts before execution. Run the following commands separately:

```powershell
.\Get-DiskSpace.ps1
.\Get-AutomaticServices.ps1
.\Get-FailedLogins.ps1
```

The last script requires permission to read the local Security event log (an elevated PowerShell session may be needed). If script execution is blocked by organizational policy, consult your administrator; do not weaken security policy to run these examples. You can review the one-line command in each script and execute it directly where permitted.

## Important notes

- The underlying commands were manually tested on Windows 11. Other Windows versions, Windows Server, and these packaged script files have not yet been runtime-tested.
- The scripts are local, read-only snapshots, not continuous monitoring. They do not send data to external services or change system settings.
- `FreeGB` represents GiB (1 GiB = 1,073,741,824 bytes). Less than 15% free space is a suggested investigation threshold, not a universal requirement.
- Automatic services may legitimately be stopped, paused or transitioning. Check expected behavior, dependencies and logs before taking action; do not start or restart every listed service blindly.
- Failed logons do not by themselves prove an attack. No matching events (which may produce a PowerShell error) do not prove no failures occurred. Check auditing, permissions and log retention. Do not publish event data or host identifiers.

## References

- [Win32_LogicalDisk — Microsoft Learn](https://learn.microsoft.com/en-us/windows/win32/cimwin32prov/win32-logicaldisk)
- [Win32_Service — Microsoft Learn](https://learn.microsoft.com/en-us/windows/win32/cimwin32prov/win32-service)
- [Service trigger events — Microsoft Learn](https://learn.microsoft.com/en-us/windows/win32/services/service-trigger-events)
- [Event 4625 — Microsoft Learn](https://learn.microsoft.com/en-us/windows/security/threat-protection/auditing/event-4625)

## Follow IT Arsenal

We share practical Windows administration tips and security news in two languages:

- English: [IT Arsenal](https://t.me/ITArsenalGlobal)
- Russian: [Системный Код | IT](https://t.me/SystemCodeIT)

Feedback and bug reports are welcome via GitHub Issues. Never include credentials, customer data or private logs.

## License

[MIT](LICENSE). The public toolkit is separate from any private project infrastructure. Use at your own discretion.

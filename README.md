# Battery Guard

A small Windows tray-free reminder: shows a floating always-on-top popup whenever
the laptop battery is charging **and** at or above 80%, prompting you to unplug
the charger. Meant as a manual substitute for laptops without a hardware/BIOS
charge-limit feature.

## When NOT to use this

If your laptop already has a hardware charge limit (for example Lenovo Vantage
"Battery Charge Threshold" on ThinkPads, or a BIOS/ASUS/Dell equivalent), use that
instead and leave this guard off. The hardware limit stops charging even when the
laptop sleeps or is shut down; this popup only works while you are looking at the
screen. Running both just shows the popup forever, because the battery then sits
at the limit while plugged in.

## How it works

- `battery-guard.ps1` polls power status every 5 seconds via
  `System.Windows.Forms.SystemInformation.PowerStatus`.
- If plugged in and battery >= threshold (default 80%), it shows a small
  topmost popup in the corner of the screen.
- Closing the popup (X) just hides it — it reappears on the next check if
  you're still plugged in above the threshold.
- The popup disappears automatically once you unplug or drop below the
  threshold.

## Install

```powershell
.\install.ps1
```

This copies a launcher into your Startup folder so the guard runs
automatically on every login, and starts it immediately for the current
session.

## Configure

Edit `$threshold = 80` in `battery-guard.ps1` to change the trigger level.

## Uninstall

Delete `battery-guard-launch.vbs` from:
`%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup`
and stop the running `powershell.exe` process running `battery-guard.ps1`
(Task Manager, or `Get-Process | Where-Object CommandLine -match battery-guard`).

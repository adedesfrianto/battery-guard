$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$startup = [Environment]::GetFolderPath('Startup')

$launcher = @"
CreateObject("Wscript.Shell").Run "powershell.exe -WindowStyle Hidden -ExecutionPolicy Bypass -File ""$here\battery-guard.ps1""", 0, False
"@
Set-Content -Path (Join-Path $here 'battery-guard-launch.vbs') -Value $launcher -Encoding ASCII

Copy-Item (Join-Path $here 'battery-guard-launch.vbs') -Destination $startup -Force
Start-Process powershell.exe -ArgumentList "-WindowStyle Hidden -ExecutionPolicy Bypass -File `"$here\battery-guard.ps1`""

Write-Host "Installed. Battery Guard will now auto-start on every login."

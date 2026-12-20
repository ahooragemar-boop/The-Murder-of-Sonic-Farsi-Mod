[Console]::OutputEncoding=[Text.Encoding]::UTF8
$ErrorActionPreference='SilentlyContinue'
$Root=Split-Path -Parent $MyInvocation.MyCommand.Path
function FindGameRoot{
$cands=@('C:\Program Files (x86)\Steam\steamapps\common\Themurderofsonicthehedgehog\The Murder of Sonic The Hedgehog','D:\SteamLibrary\steamapps\common\Themurderofsonicthehedgehog\The Murder of Sonic The Hedgehog')
foreach($c in $cands){if(Test-Path (Join-Path $c 'The Murder of Sonic The Hedgehog_Data')){return $c}}
return ''
}
$desktop=[Environment]::GetFolderPath('Desktop')
$out=Join-Path $desktop ('MR_S0MIC_TEST_REPORT_'+(Get-Date -Format 'yyyyMMdd_HHmmss'))
New-Item -ItemType Directory -Force -Path $out | Out-Null
$notes=@()
foreach($q in @('بازی تا پایان کامل شد؟','دکمه Start کار کرد؟','متن انگلیسی جایی باقی ماند؟','توضیح آیتم‌ها فارسی بودند؟','لوگو درست و با اندازه مناسب بود؟','کرش یا گیرکردن داشتی؟')){$a=Read-Host $q; $notes += "$q $a"}
Set-Content -LiteralPath (Join-Path $out 'tester_notes.txt') -Encoding UTF8 -Value $notes
foreach($fn in @('install_log.txt','check_install_status_log.txt','clean_verify_log.txt','uninstall_log.txt')){ $p=Join-Path $Root $fn; if(Test-Path $p){Copy-Item $p -Destination $out -Force} }
$gameRoot=FindGameRoot
if($gameRoot){foreach($p in @((Join-Path $gameRoot 'BepInEx\LogOutput.log'),(Join-Path $gameRoot '_MR_S0MIC_FARSI_MOD_SIGNATURE.txt'),(Join-Path $gameRoot '_MR_S0MIC_FARSI_MOD_SIGNATURE.json'))){if(Test-Path $p){Copy-Item $p -Destination $out -Force}}}
$zip=$out+'.zip'
Compress-Archive -LiteralPath (Join-Path $out '*') -DestinationPath $zip -Force
Write-Host "گزارش ساخته شد: $zip" -ForegroundColor Green
Start-Process explorer.exe $out

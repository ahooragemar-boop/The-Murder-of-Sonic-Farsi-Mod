[Console]::OutputEncoding=[Text.Encoding]::UTF8
$ErrorActionPreference='Stop'
$Root=Split-Path -Parent $MyInvocation.MyCommand.Path
$Log=Join-Path $Root 'check_install_status_log.txt'
function Log($m=''){Write-Host $m; Add-Content -LiteralPath $Log -Encoding UTF8 -Value $m}
function NormalizeGameRoot($p){
 if([string]::IsNullOrWhiteSpace($p)){return $null}
 $p=$p.Trim('"').Trim(); if([string]::IsNullOrWhiteSpace($p)){return $null}
 try{$p=(Resolve-Path -LiteralPath $p -ErrorAction Stop).Path}catch{return $null}
 if((Split-Path $p -Leaf) -eq 'The Murder of Sonic The Hedgehog_Data'){$p=Split-Path $p -Parent}
 if(Test-Path (Join-Path $p 'The Murder of Sonic The Hedgehog_Data\Managed')){return $p}
 return $null
}
function FindGameRoot{
 $cands=@('C:\Program Files (x86)\Steam\steamapps\common\Themurderofsonicthehedgehog\The Murder of Sonic The Hedgehog','D:\SteamLibrary\steamapps\common\Themurderofsonicthehedgehog\The Murder of Sonic The Hedgehog')
 foreach($c in $cands){$g=NormalizeGameRoot $c; if($g){return $g}}
 try{Add-Type -AssemblyName System.Windows.Forms; $dlg=New-Object System.Windows.Forms.FolderBrowserDialog; $dlg.Description='Select game folder or _Data folder'; if($dlg.ShowDialog() -eq [System.Windows.Forms.DialogResult]::OK){$g=NormalizeGameRoot $dlg.SelectedPath; if($g){return $g}}}catch{}
 while($true){$p=Read-Host 'Enter game folder path, or Q to cancel'; if($p -and $p.Trim().ToLower() -eq 'q'){throw 'Cancelled'}; $g=NormalizeGameRoot $p; if($g){return $g}; Write-Host 'Invalid/empty path.' -ForegroundColor Red}
}
function Check($p,$label){$exists=Test-Path -LiteralPath $p; if($exists){$prefix='OK   '}else{$prefix='MISS '}; Log ($prefix+$label+' :: '+$p); return $exists}
try{
 if(Test-Path $Log){Remove-Item $Log -Force}
 $gameRoot=FindGameRoot
 Log 'Team Mr.s0mic - Install Status Check'
 Log ('Build: PUBLIC_HARDENED_v2.1.0 | Build-ID: 9ed36efe-f346-4293-9a62-e79b4f4e81b0')
 Log "Game root: $gameRoot"
 $ok=$true
 $ok=(Check (Join-Path $gameRoot 'winhttp.dll') 'BepInEx winhttp') -and $ok
 $ok=(Check (Join-Path $gameRoot 'BepInEx\core\BepInEx.dll') 'BepInEx core') -and $ok
 $ok=(Check (Join-Path $gameRoot 'BepInEx\plugins\FarsiMod\FarsiRuntimePlugin.dll') 'FarsiRuntimePlugin.dll') -and $ok
 $ok=(Check (Join-Path $gameRoot 'BepInEx\plugins\FarsiMod\Vazirmatn-Regular.ttf') 'Vazirmatn-Regular.ttf') -and $ok
 $ok=(Check (Join-Path $gameRoot 'BepInEx\plugins\FarsiMod\CREDITS_TEAM_MR_S0MIC.txt') 'CREDITS_TEAM_MR_S0MIC.txt') -and $ok
 $sig=Join-Path $gameRoot '_MR_S0MIC_FARSI_MOD_SIGNATURE.json'
 if(Test-Path -LiteralPath $sig){
  try{
   $s=Get-Content -LiteralPath $sig -Raw -Encoding UTF8 | ConvertFrom-Json
   Log ''; Log ('Installed build: ' + $s.build + ' | Build-ID: ' + $s.build_id)
   $dll=Join-Path $gameRoot 'BepInEx\plugins\FarsiMod\FarsiRuntimePlugin.dll'
   if((Test-Path -LiteralPath $dll) -and $s.files_sha256){
    $expected=[string]$s.files_sha256.'BepInEx\plugins\FarsiMod\FarsiRuntimePlugin.dll'
    if($expected){ $actual=(Get-FileHash -LiteralPath $dll -Algorithm SHA256).Hash; if($actual -ieq $expected){ Log 'DLL hash matches installed signature: OK' } else { Log 'DLL hash MISMATCH (plugin file was changed or replaced)' } }
   }
  }catch{}
 }
 $oldFiles=@((Join-Path $gameRoot 'BepInEx\plugins\FarsiMod\story_raw_fa.json'),(Join-Path $gameRoot 'BepInEx\plugins\FarsiMod\translations.tsv'),(Join-Path $gameRoot 'BepInEx\plugins\FarsiMod\FarsiRuntimePlugin.cs'))
 $leftovers=@($oldFiles | Where-Object { Test-Path -LiteralPath $_ })
 if($leftovers.Count -gt 0){ Log ''; Log 'Old plaintext files from a previous install were found in the plugin folder:'; foreach($o in $leftovers){ Log ('  ' + $o) }; Log 'Run Install / Update once (or Clean) to remove them.' }
 $blog=Join-Path $gameRoot 'BepInEx\LogOutput.log'
 if(Test-Path -LiteralPath $blog){Log ''; Log '--- BepInEx Log Tail ---'; Get-Content -LiteralPath $blog -Tail 80 | ForEach-Object {Log $_}}
 if($ok){$overall='OK'}else{$overall='PROBLEM'}
 Log ''; Log ('Overall: '+$overall)
}catch{Log '[ERROR]'; Log $_.Exception.Message; exit 1}

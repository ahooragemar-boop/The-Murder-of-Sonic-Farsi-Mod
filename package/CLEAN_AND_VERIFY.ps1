[Console]::OutputEncoding=[Text.Encoding]::UTF8
$ErrorActionPreference='Stop'
$Root=Split-Path -Parent $MyInvocation.MyCommand.Path
$Log=Join-Path $Root 'clean_verify_log.txt'
function Log($m=''){Write-Host $m; Add-Content -LiteralPath $Log -Encoding UTF8 -Value $m}
function NormalizeGameRoot($p){if([string]::IsNullOrWhiteSpace($p)){return $null}; $p=$p.Trim('"').Trim(); try{$p=(Resolve-Path -LiteralPath $p -ErrorAction Stop).Path}catch{return $null}; if((Split-Path $p -Leaf) -eq 'The Murder of Sonic The Hedgehog_Data'){$p=Split-Path $p -Parent}; if(Test-Path (Join-Path $p 'The Murder of Sonic The Hedgehog_Data')){return $p}; return $null}
function FindGameRoot{$cands=@('C:\Program Files (x86)\Steam\steamapps\common\Themurderofsonicthehedgehog\The Murder of Sonic The Hedgehog','D:\SteamLibrary\steamapps\common\Themurderofsonicthehedgehog\The Murder of Sonic The Hedgehog'); foreach($c in $cands){$g=NormalizeGameRoot $c; if($g){return $g}}; try{Add-Type -AssemblyName System.Windows.Forms; $dlg=New-Object System.Windows.Forms.FolderBrowserDialog; $dlg.Description='Select game folder or _Data folder'; if($dlg.ShowDialog() -eq [System.Windows.Forms.DialogResult]::OK){$g=NormalizeGameRoot $dlg.SelectedPath; if($g){return $g}}}catch{}; while($true){$p=Read-Host 'Enter game folder path, or Q to cancel'; if($p -and $p.Trim().ToLower() -eq 'q'){throw 'Cancelled'}; $g=NormalizeGameRoot $p; if($g){return $g}; Write-Host 'Invalid/empty path.' -ForegroundColor Red}}
function RemovePath($p){if(Test-Path $p){if((Get-Item $p).PSIsContainer){Remove-Item $p -Recurse -Force}else{Remove-Item $p -Force}; Log "[removed] $p"}}
try{
 if(Test-Path $Log){Remove-Item $Log -Force}
 Log 'Team Mr.s0mic - Clean and Steam Verify'
 $gameRoot=FindGameRoot
 Read-Host 'Close the game, then press Enter to clean mod files'
 RemovePath (Join-Path $gameRoot 'BepInEx\plugins\FarsiMod')
 RemovePath (Join-Path $gameRoot 'BepInEx\config\team.mrs0mic.tmosth.farsi.cfg')
 RemovePath (Join-Path $gameRoot '_MR_S0MIC_FARSI_MOD_SIGNATURE.txt')
 RemovePath (Join-Path $gameRoot '_MR_S0MIC_FARSI_MOD_SIGNATURE.json')
 $plugins=Join-Path $gameRoot 'BepInEx\plugins'; $others=@(); if(Test-Path $plugins){$others=Get-ChildItem $plugins -Force | Where-Object {$_.Name -ne 'FarsiMod'}}
 if($others.Count -eq 0){RemovePath (Join-Path $gameRoot 'BepInEx'); RemovePath (Join-Path $gameRoot 'winhttp.dll'); RemovePath (Join-Path $gameRoot 'doorstop_config.ini'); RemovePath (Join-Path $gameRoot '.doorstop_version'); RemovePath (Join-Path $gameRoot 'changelog.txt')}
 Log 'Opening Steam Verify...'
 Start-Process 'steam://validate/2324650'
 Log 'After Verify finishes, run the clean game once, then install the mod again.'
}catch{Log '[ERROR]'; Log $_.Exception.Message; exit 1}

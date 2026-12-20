[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$ErrorActionPreference = 'Stop'
$Root = Split-Path -Parent $MyInvocation.MyCommand.Path
$Log = Join-Path $Root 'install_log.txt'
$BuildLabel = 'PUBLIC_HARDENED_v2.1.0'
$BuildId = '9ed36efe-f346-4293-9a62-e79b4f4e81b0'
function Log($m='') { Write-Host $m; Add-Content -LiteralPath $Log -Encoding UTF8 -Value $m }
function Banner {
  Clear-Host
  Log '============================================================'
  Log ' Team Mr.s0mic - The Murder of Sonic Farsi Mod'
  Log ' Public Hardened Installer (pre-compiled runtime, encrypted data)'
  Log (' Build: ' + $BuildLabel)
  Log '============================================================'
  Log ''
}
function AddIfExists([System.Collections.Generic.List[string]]$list, [string]$path) { if ($path -and (Test-Path -LiteralPath $path)) { $list.Add((Resolve-Path -LiteralPath $path).Path) | Out-Null } }
function GetSteamLibraries {
  $libs = New-Object 'System.Collections.Generic.List[string]'
  foreach($d in 'C','D','E','F','G','H','I','J') {
    AddIfExists $libs "$d`:\SteamLibrary"; AddIfExists $libs "$d`:\Steam"; AddIfExists $libs "$d`:\Program Files (x86)\Steam"; AddIfExists $libs "$d`:\Program Files\Steam"
  }
  try { $reg=Get-ItemProperty -Path 'HKCU:\Software\Valve\Steam' -ErrorAction SilentlyContinue; if($reg.SteamPath){ AddIfExists $libs ($reg.SteamPath -replace '/','\') } } catch {}
  $more = New-Object 'System.Collections.Generic.List[string]'
  foreach($l in ($libs | Select-Object -Unique)) {
    $vdf=Join-Path $l 'steamapps\libraryfolders.vdf'
    if(Test-Path -LiteralPath $vdf){
      $txt=Get-Content -LiteralPath $vdf -Raw -ErrorAction SilentlyContinue
      foreach($m in [regex]::Matches($txt,'"path"\s+"([^\"]+)"')) { AddIfExists $more (($m.Groups[1].Value) -replace '\\\\','\') }
    }
  }
  foreach($p in $more){ AddIfExists $libs $p }
  return @($libs | Select-Object -Unique)
}
function NormalizeGameRoot($p){
  if([string]::IsNullOrWhiteSpace($p)){ return $null }
  $p=$p.Trim('"').Trim()
  if([string]::IsNullOrWhiteSpace($p)){ return $null }
  try { $p=(Resolve-Path -LiteralPath $p -ErrorAction Stop).Path } catch { return $null }
  if((Split-Path $p -Leaf) -eq 'The Murder of Sonic The Hedgehog_Data'){
    $p=Split-Path $p -Parent
  }
  if(Test-Path -LiteralPath (Join-Path $p 'The Murder of Sonic The Hedgehog_Data\Managed')){ return $p }
  if(Test-Path -LiteralPath (Join-Path $p 'The Murder of Sonic The Hedgehog_Data\sharedassets0.assets')){ return $p }
  return $null
}
function SelectGameFolderDialog{
  try{
    Add-Type -AssemblyName System.Windows.Forms -ErrorAction Stop
    [System.Windows.Forms.Application]::EnableVisualStyles()
    $dlg=New-Object System.Windows.Forms.FolderBrowserDialog
    $dlg.Description='Select the game folder: The Murder of Sonic The Hedgehog. If needed, selecting the _Data folder also works.'
    $dlg.ShowNewFolderButton=$false
    if($dlg.ShowDialog() -eq [System.Windows.Forms.DialogResult]::OK){ return (NormalizeGameRoot $dlg.SelectedPath) }
  }catch{}
  return $null
}
function FindGameRoot{
  $cands=New-Object 'System.Collections.Generic.List[string]'
  function AddCand($p){ $g=NormalizeGameRoot $p; if($g){ $cands.Add($g) | Out-Null } }
  AddCand 'C:\Program Files (x86)\Steam\steamapps\common\Themurderofsonicthehedgehog\The Murder of Sonic The Hedgehog'
  AddCand 'D:\SteamLibrary\steamapps\common\Themurderofsonicthehedgehog\The Murder of Sonic The Hedgehog'
  AddCand (Split-Path $Root -Parent)
  AddCand (Split-Path (Split-Path $Root -Parent) -Parent)
  foreach($lib in GetSteamLibraries){
    $common=Join-Path $lib 'steamapps\common'
    if(!(Test-Path -LiteralPath $common)){ continue }
    AddCand (Join-Path $common 'Themurderofsonicthehedgehog\The Murder of Sonic The Hedgehog')
    AddCand (Join-Path $common 'The Murder of Sonic The Hedgehog')
    AddCand (Join-Path $common 'The Murder of Sonic the Hedgehog')
    Get-ChildItem -LiteralPath $common -Directory -ErrorAction SilentlyContinue | ForEach-Object {
      if($_.Name -match 'sonic|murder|hedgehog'){
        AddCand $_.FullName
        AddCand (Join-Path $_.FullName 'The Murder of Sonic The Hedgehog')
      }
    }
  }
  $unique=@($cands | Select-Object -Unique)
  if($unique.Count -gt 0){ return $unique[0] }
  Write-Host ''
  Write-Host 'Game folder was not found automatically.' -ForegroundColor Yellow
  Write-Host 'A folder picker will open. Select the main game folder or the _Data folder.' -ForegroundColor Yellow
  $picked=SelectGameFolderDialog
  if($picked){ return $picked }
  while($true){
    $p=Read-Host 'Enter game folder path, or type Q to cancel'
    if($p -and $p.Trim().ToLowerInvariant() -eq 'q'){ throw 'Game folder was not selected.' }
    $g=NormalizeGameRoot $p
    if($g){ return $g }
    Write-Host 'Invalid path. It must contain The Murder of Sonic The Hedgehog_Data.' -ForegroundColor Red
  }
}

function CopyDir($src,$dst){ if(Test-Path -LiteralPath $src){ New-Item -ItemType Directory -Force -Path $dst | Out-Null; Copy-Item -Path (Join-Path $src '*') -Destination $dst -Recurse -Force } }
function BackupExisting($gameRoot){
  $stamp=Get-Date -Format 'yyyyMMdd_HHmmss'
  $bdir=Join-Path $gameRoot "_MR_S0MIC_PUBLIC_BACKUP\$stamp"
  New-Item -ItemType Directory -Force -Path $bdir | Out-Null
  foreach($rel in @('BepInEx\plugins\FarsiMod','BepInEx\config\team.mrs0mic.tmosth.farsi.cfg','BepInEx\LogOutput.log','_MR_S0MIC_FARSI_MOD_SIGNATURE.txt','_MR_S0MIC_FARSI_MOD_SIGNATURE.json')){
    $src=Join-Path $gameRoot $rel
    if(Test-Path -LiteralPath $src){ $dst=Join-Path $bdir $rel; New-Item -ItemType Directory -Force -Path (Split-Path $dst -Parent) | Out-Null; Move-Item -LiteralPath $src -Destination $dst -Force; Log "[backup old] $rel" }
  }
}
function Sha256($path){ (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash }
function WriteSignature($gameRoot,$pluginDir){
  $files=[ordered]@{}
  foreach($rel in @('BepInEx\plugins\FarsiMod\FarsiRuntimePlugin.dll','BepInEx\plugins\FarsiMod\Vazirmatn-Regular.ttf','BepInEx\plugins\FarsiMod\NOTICE_DO_NOT_REPACKAGE.txt')){ $p=Join-Path $gameRoot $rel; if(Test-Path -LiteralPath $p){ $files[$rel]=Sha256 $p } }
  $sig=[ordered]@{ team='Team Mr.s0mic'; credit_fa='فارسی‌سازی و بسته‌بندی توسط تیم Mr.s0mic'; project='The Murder of Sonic the Hedgehog Persian Localization'; build=$BuildLabel; build_id=$BuildId; installed_at=(Get-Date).ToString('o'); note='DRM نیست؛ فقط ثبت اعتبار و تشخیص نسخه اصلی است.'; files_sha256=$files }
  $json=$sig | ConvertTo-Json -Depth 5
  Set-Content -LiteralPath (Join-Path $gameRoot '_MR_S0MIC_FARSI_MOD_SIGNATURE.json') -Encoding UTF8 -Value $json
  $txt=@('Team Mr.s0mic','فارسی‌سازی و بسته‌بندی توسط تیم Mr.s0mic','The Murder of Sonic the Hedgehog - Persian Localization',('Build: ' + $BuildLabel),('Build-ID: ' + $BuildId),'')
  foreach($k in $files.Keys){ $txt += "$k : $($files[$k])" }
  Set-Content -LiteralPath (Join-Path $gameRoot '_MR_S0MIC_FARSI_MOD_SIGNATURE.txt') -Encoding UTF8 -Value $txt
  Copy-Item -LiteralPath (Join-Path $gameRoot '_MR_S0MIC_FARSI_MOD_SIGNATURE.txt') -Destination (Join-Path $pluginDir 'CREDITS_TEAM_MR_S0MIC.txt') -Force
  Set-Content -LiteralPath (Join-Path $pluginDir 'MR_S0MIC_MOD_SIGNATURE.json') -Encoding UTF8 -Value $json
}
try {
  if(Test-Path $Log){ Remove-Item $Log -Force }
  Banner
  Log 'No Python and no compiler are required. The runtime plugin ships pre-compiled (DLL) with encrypted embedded data.'
  $gameRoot=FindGameRoot
  $dataDir=Join-Path $gameRoot 'The Murder of Sonic The Hedgehog_Data'
  $managed=Join-Path $dataDir 'Managed'
  Log "Game root: $gameRoot"
  Read-Host 'Close the game and Steam, then press Enter to install'
  BackupExisting $gameRoot
  # Install BepInEx safely without deleting other plugins
  foreach($name in @('winhttp.dll','doorstop_config.ini','.doorstop_version','changelog.txt')){ $src=Join-Path $Root "BepInExPack\$name"; if(Test-Path -LiteralPath $src){ Copy-Item -LiteralPath $src -Destination (Join-Path $gameRoot $name) -Force; Log "[copy] $name" } }
  CopyDir (Join-Path $Root 'BepInExPack\BepInEx\core') (Join-Path $gameRoot 'BepInEx\core')
  $pluginDir=Join-Path $gameRoot 'BepInEx\plugins\FarsiMod'
  New-Item -ItemType Directory -Force -Path $pluginDir | Out-Null
  $srcDll=Join-Path $Root 'BepInExPack\BepInEx\plugins\FarsiMod\FarsiRuntimePlugin.dll'
  if(!(Test-Path -LiteralPath $srcDll)){ throw 'FarsiRuntimePlugin.dll was not found in the package. Extract the ZIP again.' }
  Copy-Item -LiteralPath $srcDll -Destination (Join-Path $pluginDir 'FarsiRuntimePlugin.dll') -Force
  Log '[plugin copy] FarsiRuntimePlugin.dll'
  foreach($src in @((Join-Path $Root 'BepInExPack\fonts\Vazirmatn-Regular.ttf'),(Join-Path $Root 'CREDITS_TEAM_MR_S0MIC.txt'),(Join-Path $Root 'NOTICE_DO_NOT_REPACKAGE.txt'))){ if(Test-Path -LiteralPath $src){ Copy-Item -LiteralPath $src -Destination (Join-Path $pluginDir (Split-Path $src -Leaf)) -Force; Log "[plugin copy] $(Split-Path $src -Leaf)" } }
  WriteSignature $gameRoot $pluginDir
  Log ''
  Log ('Install finished. Build: ' + $BuildLabel)
  Log 'Run the game now.'
  Log 'If there is any problem, run Check Status and send the log files.'
} catch {
  Log '[ERROR]'
  Log $_.Exception.Message
  Log $_.ScriptStackTrace
  Write-Host 'Install failed. Send install_log.txt.' -ForegroundColor Red
  exit 1
}

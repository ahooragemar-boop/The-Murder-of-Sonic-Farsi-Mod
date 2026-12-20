[Console]::OutputEncoding=[Text.Encoding]::UTF8
$Host.UI.RawUI.WindowTitle='Team Mr.s0mic - Sonic Farsi Mod Public Installer'
Set-Location -LiteralPath $PSScriptRoot
function WL($t='', $c='Gray'){Write-Host $t -ForegroundColor $c}
function Banner{
 Clear-Host
 WL '============================================================' Yellow
 WL ' Team Mr.s0mic - The Murder of Sonic Farsi Mod' Cyan
 WL ' Public No-Python Runtime-Safe Installer' Green
 WL '============================================================' Yellow
 WL ''
 WL 'Compatible menu: ASCII only, to avoid old Windows console issues.' White
 WL ''
}
while($true){
 Banner
 WL '  1) Install / Update Farsi Mod' Green
 WL '  2) Check install status / create debug log' Cyan
 WL '  3) Uninstall mod' Red
 WL '  4) Clean mod files + open Steam Verify' Magenta
 WL '  5) Collect tester report' White
 WL '  6) Open README_FA.txt' Gray
 WL '  7) Exit' DarkGray
 $ch=Read-Host 'Choose an option'
 switch($ch){
  '1' { powershell -NoProfile -ExecutionPolicy Bypass -File '.\INSTALL_MOD.ps1'; Pause; exit $LASTEXITCODE }
  '2' { powershell -NoProfile -ExecutionPolicy Bypass -File '.\CHECK_STATUS.ps1'; Pause; exit $LASTEXITCODE }
  '3' { powershell -NoProfile -ExecutionPolicy Bypass -File '.\UNINSTALL_MOD.ps1'; Pause; exit $LASTEXITCODE }
  '4' { powershell -NoProfile -ExecutionPolicy Bypass -File '.\CLEAN_AND_VERIFY.ps1'; Pause; exit $LASTEXITCODE }
  '5' { powershell -NoProfile -ExecutionPolicy Bypass -File '.\COLLECT_TEST_REPORT.ps1'; Pause; exit $LASTEXITCODE }
  '6' { Start-Process notepad.exe -ArgumentList 'README_FA.txt' }
  '7' { exit 0 }
  default { WL 'Invalid option.' Red; Start-Sleep 1 }
 }
}

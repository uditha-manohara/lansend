& 'C:\Program Files (x86)\Windows Kits\10\App Certification Kit\makeappx.exe' pack /o /d support\build\msix /nv /p app\windows\lansend_msix_helper.msix

Push-Location app

fvm flutter clean
fvm flutter pub get
fvm flutter build windows

Pop-Location

$staging = Join-Path $PSScriptRoot '..\build\windows\staging'
$output = Join-Path $PSScriptRoot '..\build\windows\output'
if (Test-Path -LiteralPath $staging) { Remove-Item -LiteralPath $staging -Force -Recurse }
New-Item -ItemType Directory -Force -Path $staging | Out-Null
New-Item -ItemType Directory -Force -Path $output | Out-Null
Copy-Item -Path "app\build\windows\x64\runner\Release\*" -Destination $staging -Recurse
Copy-Item -LiteralPath "app\assets\img\logo.ico" -Destination $staging
Copy-Item -Path "support\build\windows\x64\*" -Destination $staging -Recurse -ErrorAction SilentlyContinue

iscc .\support\scripts\compile_windows_exe-inno.iss

Write-Output 'Generated Windows exe installer!'

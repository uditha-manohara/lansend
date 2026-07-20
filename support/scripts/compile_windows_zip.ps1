cd app

fvm flutter clean
fvm flutter pub get
fvm flutter build windows

Compress-Archive -Path build/windows/x64/runner/Release/* -DestinationPath LANSend-XXX-windows-x86-64.zip

cd ..

Write-Output 'Generated Windows zip!'

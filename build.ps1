dart compile exe bin/getxarch.dart -o bin/getxarch.exe
Copy-Item "$PSScriptRoot\bin\getxarch.exe" -Destination "C:\Users\yusuf.kurt\AppData\Local\Pub\Cache\bin\getxarch.exe" -Force
Write-Host "✓ getxarch güncellendi." -ForegroundColor Green

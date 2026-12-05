$ReleaseBase = "https://github.com/kahmed06/NYIT-ETEC310-Software-Setup/releases/download/v1.0"
$InstallDir = "C:\SDRPP"

New-Item -ItemType Directory -Force -Path $InstallDir | Out-Null
Write-Host "Downloading SDR++ and Zadig..."
Invoke-WebRequest -Uri "$ReleaseBase/sdrpp_windows_x64.zip" -OutFile "$InstallDir\sdrpp.zip"
Invoke-WebRequest -Uri "$ReleaseBase/zadig-2.9.exe" -OutFile "$InstallDir\zadig.exe"

Expand-Archive -Path "$InstallDir\sdrpp.zip" -DestinationPath $InstallDir -Force
Remove-Item "$InstallDir\sdrpp.zip"

Write-Host "Done! SDR++ installed to $InstallDir. Run zadig.exe first to install the WinUSB driver."

# NYIT-ETEC310-Software-Setup
Direct Link for GitHub repository ([https://github.com/](https://github.com/kahmed06/NYIT-ETEC310-Software-setup) 
Windows Installation
1.	Download & Extract:
o	Option A (Automatic via PowerShell): Open PowerShell and run:
```PowerShell
irm https://raw.githubusercontent.com/kahmed06/NYIT-ETEC310-Software-setup/main/install_windows.ps1 | iex
o	Option B (Manual): Click Releases on the right side of this GitHub page, download sdrpp_windows_x64.zip and zadig-2.9.exe, and extract sdrpp_windows_x64.zip into C:\SDRPP.
2.	Install the RTL-SDR Driver:
o	Plug in your Nooelec NESDR USB dongle.
o	Open C:\SDRPP\zadig.exe.
o	Click Options > List All Devices, select Bulk-In, Interface (Interface 0) (or RTL2838UHIDIR), make sure the target driver box reads WinUSB, and click Install Driver (or Replace Driver).
o	Verification: Open Windows Device Manager and confirm the device appears under Universal Serial Bus devices with no warning icon.
3.	Launch SDR++:
o	Open C:\SDRPP and double-click sdrpp.exe.
o	Verification: In the top-left Source dropdown, select RTL-SDR and click the blue Play button.
macOS Installation
1.	Download & Install:
o	Option A (Automatic via Terminal): Open Terminal and run:
```Bash
curl -fsSL https://raw.githubusercontent.com/<YOUR-USERNAME>/sdr-course-setup/main/install_mac.sh | bash
o	Option B (Manual): Click Releases on the right side of this GitHub page, download sdrpp_macos_arm.zip (M1/M2/M3/M4 Macs) or sdrpp_macos_intel.zip (older Intel Macs), unzip it, drag SDR++.app into Applications, and run xattr -cr /Applications/SDR++.app in Terminal so macOS allows the unsigned app to open.
2.	Launch SDR++:
o	Plug in your Nooelec NESDR USB dongle (no extra driver installation is required on macOS).
o	Open SDR++ from your Applications folder.
o	Verification: Select RTL-SDR in the top-left Source dropdown and click the Play button to see live spectrum activity.

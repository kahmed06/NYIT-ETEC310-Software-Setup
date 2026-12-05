# NYIT-ETEC310-Software-Setup
## Windows Installation

1. **Download & Install:**
   * **Option A (Automatic via PowerShell):** Open PowerShell and run:
     ```powershell
     irm [https://raw.githubusercontent.com/kahmed06/NYIT-ETEC310-Software-setup/main/install_windows.ps1](https://raw.githubusercontent.com/kahmed06/NYIT-ETEC310-Software-setup/main/install_windows.ps1) | iex
     ```
   * **Option B (Manual):** Click **Releases** on the right side of this GitHub page, download `sdrpp_windows_x64.zip` and `zadig-2.9.exe`, and extract `sdrpp_windows_x64.zip` into `C:\SDRPP`.

2. **Install the RTL-SDR Driver:**
   * Plug in your Nooelec NESDR USB dongle.
   * Open `C:\SDRPP\zadig.exe` (or `zadig-2.9.exe`).
   * Click **Options > List All Devices**, select **Bulk-In, Interface (Interface 0)** (or **RTL2838UHIDIR**), make sure the target driver box reads **WinUSB**, and click **Install Driver** (or **Replace Driver**).
   * *Verification:* Open Windows Device Manager and confirm the device appears under **Universal Serial Bus devices** with no warning icon.

3. **Launch SDR++:**
   * Open `C:\SDRPP` and double-click `sdrpp.exe`.
   * *Verification:* In the top-left **Source** dropdown, select **RTL-SDR** and click the blue **Play** button.

---

## macOS Installation

1. **Download & Install:**
   * **Option A (Automatic via Terminal):** Open Terminal and run:
     ```bash
     curl -fsSL [https://raw.githubusercontent.com/kahmed06/NYIT-ETEC310-Software-setup/main/install_mac.sh](https://raw.githubusercontent.com/kahmed06/NYIT-ETEC310-Software-setup/main/install_mac.sh) | bash
     ```
   * **Option B (Manual):** Click **Releases** on the right side of this GitHub page, download `sdrpp_macos_arm.zip` (M1/M2/M3/M4 Macs) or `sdrpp_macos_intel.zip` (older Intel Macs), unzip it, drag `SDR++.app` into **Applications**, and run the following command in Terminal so macOS allows the unsigned app to open:
     ```bash
     xattr -cr /Applications/SDR++.app
     ```

2. **Launch SDR++:**
   * Plug in your Nooelec NESDR USB dongle (no extra driver installation is required on macOS).
   * Open **SDR++** from your **Applications** folder.
   * *Verification:* Select **RTL-SDR** in the top-left **Source** dropdown and click the **Play** button to see live spectrum activity.

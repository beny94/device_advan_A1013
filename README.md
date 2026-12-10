# TWRP Device Tree for Advan Tab VX Lite (A1013 / Unisoc T618)

Custom TWRP recovery device tree for **Advan Tab VX Lite (Model 1013)** powered by Unisoc Tiger T618 (UMS512 / SharkL5Pro).

---

## Device Specifications

| Parameter | Details |
| :--- | :--- |
| **Manufacturer** | ADVAN |
| **Model** | 1013 (TAB_VX_LITE) |
| **SoC** | Unisoc Tiger T618 (UMS512 1H10 / SharkL5Pro) |
| **Architecture** | ARM64 (aarch64) |
| **Kernel Version** | 5.4.210 (GKI) |
| **Android Version** | 13 (SDK 33) |
| **Screen Resolution** | 1200 x 2000 |
| **Storage Scheme** | Virtual A/B (VAB) + Dynamic Partitions (Super) |
| **Recovery Architecture** | Vendor Boot (Header Version 4) |

---

## Building TWRP via GitHub Actions

This repository includes a ready-to-use GitHub Actions workflow (`.github/workflows/build-twrp.yml`).

1. Push or fork this repository to your GitHub account.
2. Go to the **Actions** tab on your GitHub repository.
3. Select **Build TWRP Recovery for Advan Tab VX Lite (A1013)**.
4. Click **Run workflow** (or trigger by pushing to `main` branch).
5. Once finished (~30-40 minutes), download the compiled recovery image from the **Artifacts** section.

---

## Flashing / Testing TWRP Safely

> **Warning:** Do NOT flash permanently before testing!

### 1. Test Without Flashing (Safe Boot)
Put your tablet into fastboot mode (`adb reboot bootloader`):
```bash
fastboot boot recovery.img
```
*(If fastboot boot is rejected on Unisoc v4 vendor_boot devices)*:
```bash
# Backup your current stock vendor_boot first!
adb shell "su -c 'dd if=/dev/block/by-name/vendor_boot of=/sdcard/vendor_boot_backup.img'"

# Flash to active slot only for testing
fastboot flash vendor_boot recovery.img
```

---

## Credits
- TeamWin Recovery Project (TWRP)
- Minimal TWRP Manifest
- ADVAN / Unisoc Open Source

# unlocker
# Modular Android Partition Flashing & Management Tool
# 언락커! (세계 최초 자녀 보호 기능 뚫어주는 앱!!!!!!!!!!!!!!! / 모바일펜스,키위플레이,자녀 보호 기능 뚫기 1위!!!)
# 학생이 직접 만듬
# 요즘 바이러스를 포함한 프로젝트가 Github에 나오고 있습니다 꼭 Park8254가 아이디인지 확인하세요


A lightweight, modular Windows Batch (`.cmd`) framework designed to automate ADB and Fastboot partition operations across multiple devices.

---

## 📌 Project Architecture

Instead of maintaining a single monolithic script, operations are divided into modular helper scripts (`.helper` files):

* **`main.cmd`**: Interactive CLI interface that routes user actions to specific modules.
* **`adb.helper`**: Handles device connectivity checks and mode transitions (ADB -> Fastboot).
* **`A16.helper`**: Contains specific flashing and extraction subroutines for Galaxy A16 targets.
* **`S26.helper`**: Extensible helper template for additional target devices.

---

## 🚀 Prerequisites

1. **Android Platform Tools**: Ensure `adb` and `fastboot` are installed and added to your system environment variables (`PATH`).
2. **USB Debugging**: Enabled under **Developer Options** on the target device.
3. **Unlocked Bootloader**: Required for flashing custom image files (`system.img`, `boot.img`, etc.).
4. **Image Files**: Place target partition files (`boot.img`, `system.img`, `vendor.img`) in the root folder alongside `main.cmd`.

---

## 🛠️ Usage

1. Open a terminal or double-click **`main.cmd`**.
2. Select **Option 1** to verify the device is detected via ADB.
3. Select **Option 2** to enter Bootloader (Fastboot) mode.
4. Execute individual partition routines (`boot`, `system`, or `vendor`) as needed.

---

## ⚠️ Notes

* Modifying raw OS partitions can cause device boot loops if incompatible binaries are flashed. Always maintain stock backups.
* Root permissions (`su`) are required on the target device if you intend to run partition dump tasks (`adb shell dd`).
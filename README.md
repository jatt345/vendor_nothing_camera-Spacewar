# vendor_nothing_camera-Spacewar (Lunaris-AOSP `16.2` / `17.0`)

Standalone `vendor/nothing/camera` repository for **Nothing Phone (1) (`Spacewar`)** paired with [jatt345/spacewar-new-camera-modified-dt](https://github.com/jatt345/spacewar-new-camera-modified-dt).

> Because the patched `NTCamera.apk` (`16.5.01.66.00`, `v27`) is **161.35 MiB** (over GitHub's 100 MiB git file limit), the APK is attached under **[Releases](https://github.com/jatt345/vendor_nothing_camera-Spacewar/releases)** instead of committed to git history.

## Credits
- Massive thanks to **MySelly (`@myselly`)**, **crDroid Android** (`crdroidandroid/vendor_nothing_camera-Spacewar`), and **The LineageOS Project** for the original `vendor_nothing_camera` layout and Spacewar bringup.
- Nothing Camera belongs to **Nothing Technology Limited**.

## Setup (1 command)
After cloning this repo into `vendor/nothing/camera`, fetch `NTCamera.apk` (`v27`):
```bash
bash vendor/nothing/camera/fetch_apk.sh
```
That downloads `NTCamera.apk` from the `v27` release directly into `proprietary/system/priv-app/NTCamera/NTCamera.apk` and verifies its SHA-256.

## Included Pre-Configured Files
- `Android.bp` — `presigned: true`, `privileged: true`, `overrides: ["Aperture", "Camera2", "Snap"]`, `dex_preopt: { enabled: false }`, `optional_uses_libs: ["libcdsprpc.so", "libOpenCL.so"]`.
- `proprietary/system/etc/permissions/privapp-permissions-NTCamera.xml` — includes `<hidden-api-whitelisted-app package="com.nothing.camera" />`.
- `proprietary/system/etc/permissions/NTCamera-google-permissions.xml` — kept intact.
- `proprietary/system/etc/sysconfig/nothing-hiddenapi-package-allowlist.xml` — kept intact.
- `camera-vendor.mk`, `nothing-camera.mk`, `Android.mk`, `BoardConfigVendor.mk`, `proprietary-files.txt`.

## `NTCamera.apk` (`v27`) Changes
- Video `1080p ↔ 4K` / FPS blur freeze fixed (`CameraVideoMode.checkCameraIdRestriction`)
- Time-Lapse `1080P ↔ 4K` blur freeze fixed (`CameraVideoMode.onSharedPreferenceChanged` `:pswitch_9`)
- Portrait → Photo rear-camera flip fixed (`SettingContext.checkIfIdWillChangeWhenModeChange`)
- `GlyphBridge` (`video_leds_effect`, `all_white_leds_br`, `allOff()`) + UI toggles enabled (`ProductConfig`)
- Signed with debug keystore (`SHA-256: d3493c0cd17f...`) so future updates can be installed via `adb install -r` without rebuilding the ROM.
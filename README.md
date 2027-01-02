# vendor_nothing_camera-Spacewar (Lunaris-AOSP `16.2` / `17.0`)

Standalone `vendor/nothing/camera` repository for **Nothing Phone (1) (`Spacewar`)** paired with [jatt345/spacewar-new-camera-modified-dt](https://github.com/jatt345/spacewar-new-camera-modified-dt).

> Because the patched `NTCamera.apk` (`16.5.01.66.00`, latest: `v46`) is **161.35 MiB** (over GitHub's 100 MiB git file limit), the APK is attached under **[Releases](https://github.com/jatt345/vendor_nothing_camera-Spacewar/releases/latest)** instead of committed to git history.

## Credits
- Massive thanks to **MySelly (`@myselly`)**, **crDroid Android** (`crdroidandroid/vendor_nothing_camera-Spacewar`), **The LineageOS Project**, and **Lunaris-AOSP** for the original `vendor_nothing_camera` layout, platform integration, and Spacewar bringup.
- Nothing Camera belongs to **Nothing Technology Limited**.

## Setup (Automatic on `envsetup.sh`)
After syncing this repo into `vendor/nothing/camera`, running `. build/envsetup.sh` automatically triggers `vendorsetup.sh` to fetch and SHA-256 verify the latest `NTCamera.apk` release (currently `v46`) if missing. To update an older cached APK or re-verify manually, run:
```bash
bash vendor/nothing/camera/fetch_apk.sh
```
That automatically pulls `NTCamera.apk` from `releases/latest` into `proprietary/system/priv-app/NTCamera/NTCamera.apk` and verifies its SHA-256 against `NTCamera.apk.sha256`. (Pass a specific tag like `bash vendor/nothing/camera/fetch_apk.sh v27` to pin an older release.)

## Included Pre-Configured Files
- `Android.bp` — `soong_namespace {}`, `presigned: true`, `preprocessed: true`, `privileged: true`, `overrides: ["Aperture", "Camera", "Camera2", "GoogleCameraGo", "Snap"]`, `enforce_uses_libs: false`, `dex_preopt: { enabled: false }`.
- `proprietary/system/etc/permissions/privapp-permissions-NTCamera.xml` — grants the required `signature|privileged` permissions (`CONTROL_DEVICE_LIGHTS`, `STATUS_BAR`, `SYSTEM_CAMERA`, `WRITE_SECURE_SETTINGS`) under `ro.control_privapp_permissions=enforce`.
- `proprietary/system/etc/permissions/NTCamera-google-permissions.xml` — Google Lens camera integration feature flag (`com.google.lens.feature.CAMERA_INTEGRATION`).
- `proprietary/system/etc/sysconfig/nothing-hiddenapi-package-allowlist.xml` — canonical `<hidden-api-whitelisted-app package="com.nothing.camera" />` allowlist.
- `camera-vendor.mk`, `nothing-camera.mk`, `BoardConfigVendor.mk`, `proprietary-files.txt`.

## `NTCamera.apk` (`v46`) Changes
- Smooth iPhone-style zoom animation (`480 ms` rear / `400 ms` front, `PathInterpolator(0.22, 1.0, 0.36, 1.0)`), removed 10% start jump in `CameraBottomFunctionUINode.startZoomAnimator`
- Lighter `ZoomSliderViewV2` preset damping (`20.0 -> 10.0`)
- Removed `isContinuous` gate on same-lens zoom button taps (`1x ↔ 2x` animates smoothly)
- Global root fix in `ZoomConfigItem.getCameraIdByZoomValue`: clamps negative (`-1`) camera IDs to `0` across all 10 callers
- Video `1080p ↔ 4K` / FPS blur freeze fixed (`CameraVideoMode.checkCameraIdRestriction`)
- Time-Lapse `1080P ↔ 4K` blur freeze fixed (`CameraVideoMode.onSharedPreferenceChanged` `:pswitch_9`)
- Portrait → Photo rear-camera flip fixed (`SettingContext.checkIfIdWillChangeWhenModeChange`)
- `GlyphBridge` (`video_leds_effect`, `all_white_leds_br`, `allOff()`) + UI toggles enabled (`ProductConfig`)
- Watermark toggle, Border/Classic style selection, and preview-vs-saved output consistency fixed
- Presets & Filters (FilterNode) applied to captured photos
- Motion Photo capture, MP4 embedding, and ConditionVariable race fixed
- Signed with debug keystore (`SHA-256: d3493c0cd17f...`) so future updates can be installed via `adb install -r` without rebuilding the ROM.

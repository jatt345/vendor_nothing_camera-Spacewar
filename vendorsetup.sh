_ntcamera_apk="vendor/nothing/camera/proprietary/system/priv-app/NTCamera/NTCamera.apk"
if [ ! -s "${_ntcamera_apk}" ] && [ -f "vendor/nothing/camera/fetch_apk.sh" ]; then
    echo "==> NTCamera.apk missing; fetching latest release..."
    bash "vendor/nothing/camera/fetch_apk.sh" || \
        echo "WARNING: Failed to auto-fetch NTCamera.apk; run 'bash vendor/nothing/camera/fetch_apk.sh' manually."
fi
unset _ntcamera_apk
_ntcam_top="$(gettop 2>/dev/null || pwd)"
_ntcam_dir="${_ntcam_top}/vendor/nothing/camera"
_ntcam_apk="${_ntcam_dir}/proprietary/system/priv-app/NTCamera/NTCamera.apk"
if [ ! -s "${_ntcam_apk}" ] && [ -f "${_ntcam_dir}/fetch_apk.sh" ]; then
    echo "==> NTCamera.apk missing; fetching latest release..."
    bash "${_ntcam_dir}/fetch_apk.sh" || \
        echo "WARNING: Failed to auto-fetch NTCamera.apk; run 'bash vendor/nothing/camera/fetch_apk.sh' manually."
fi
unset _ntcam_top _ntcam_dir _ntcam_apk
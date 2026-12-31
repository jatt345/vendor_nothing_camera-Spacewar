#!/usr/bin/env bash
set -euo pipefail

# Downloads the latest NTCamera.apk release (or a specific tag if passed as $1)
# into proprietary/system/priv-app/NTCamera/NTCamera.apk and verifies SHA-256.

TAG="${1:-latest}"
REPO="jatt345/vendor_nothing_camera-Spacewar"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OUT_FILE="${SCRIPT_DIR}/proprietary/system/priv-app/NTCamera/NTCamera.apk"

if [[ "${TAG}" == "latest" ]]; then
    BASE_URL="https://github.com/${REPO}/releases/latest/download"
else
    BASE_URL="https://github.com/${REPO}/releases/download/${TAG}"
fi

APK_URL="${BASE_URL}/NTCamera.apk"
SHA_URL="${BASE_URL}/NTCamera.apk.sha256"

mkdir -p "$(dirname "${OUT_FILE}")"
echo "==> Downloading ${APK_URL} ..."
curl -fL --progress-bar -o "${OUT_FILE}" "${APK_URL}"

ACTUAL_SHA256="$(sha256sum "${OUT_FILE}" | awk '{print $1}')"
if EXPECTED_LINE="$(curl -fsSL "${SHA_URL}" 2>/dev/null)"; then
    EXPECTED_SHA256="$(echo "${EXPECTED_LINE}" | awk '{print $1}' | tr '[:upper:]' '[:lower:]')"
    if [[ "${ACTUAL_SHA256}" != "${EXPECTED_SHA256}" ]]; then
        echo "ERROR: SHA-256 mismatch!"
        echo "  Expected: ${EXPECTED_SHA256}"
        echo "  Actual:   ${ACTUAL_SHA256}"
        exit 1
    fi
    echo "==> OK! Verified ${OUT_FILE} (SHA-256: ${ACTUAL_SHA256})."
else
    echo "==> Downloaded ${OUT_FILE} (no .sha256 sidecar for tag '${TAG}', SHA-256: ${ACTUAL_SHA256})."
fi
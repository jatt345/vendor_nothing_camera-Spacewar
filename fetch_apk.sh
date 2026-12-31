#!/usr/bin/env bash
set -euo pipefail

# Downloads NTCamera.apk (v27) from this repo's GitHub Release into
# proprietary/system/priv-app/NTCamera/NTCamera.apk and verifies SHA-256.

TAG="${1:-v27}"
REPO="jatt345/vendor_nothing_camera-Spacewar"
EXPECTED_SHA256="e557a490c71fb53d832dd616fb5bb7dc927a3cab9fce1a6c8f209e8bc0223085"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OUT_FILE="${SCRIPT_DIR}/proprietary/system/priv-app/NTCamera/NTCamera.apk"
URL="https://github.com/${REPO}/releases/download/${TAG}/NTCamera.apk"

mkdir -p "$(dirname "${OUT_FILE}")"
echo "==> Downloading ${URL} ..."
curl -fL --progress-bar -o "${OUT_FILE}" "${URL}"

ACTUAL_SHA256="$(sha256sum "${OUT_FILE}" | awk '{print $1}')"
if [[ "${ACTUAL_SHA256}" != "${EXPECTED_SHA256}" ]]; then
    echo "ERROR: SHA-256 mismatch!"
    echo "  Expected: ${EXPECTED_SHA256}"
    echo "  Actual:   ${ACTUAL_SHA256}"
    exit 1
fi
echo "==> OK! Verified ${OUT_FILE} (SHA-256 matches)."
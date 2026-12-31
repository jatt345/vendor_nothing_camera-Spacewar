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
TMP_FILE="$(mktemp "${OUT_FILE}.tmp.XXXXXX")"
trap 'rm -f "${TMP_FILE}"' EXIT

echo "==> Downloading ${APK_URL} ..."
curl -fL --progress-bar -o "${TMP_FILE}" "${APK_URL}"

if command -v sha256sum >/dev/null 2>&1; then
    ACTUAL_SHA256="$(sha256sum "${TMP_FILE}" | awk '{print $1}')"
elif command -v shasum >/dev/null 2>&1; then
    ACTUAL_SHA256="$(shasum -a 256 "${TMP_FILE}" | awk '{print $1}')"
else
    echo "ERROR: Neither sha256sum nor shasum found." >&2
    exit 1
fi

if EXPECTED_LINE="$(curl -fsSL "${SHA_URL}" 2>/dev/null)"; then
    EXPECTED_SHA256="$(echo "${EXPECTED_LINE}" | awk '{print $1}' | tr '[:upper:]' '[:lower:]')"
    if [[ "${ACTUAL_SHA256}" != "${EXPECTED_SHA256}" ]]; then
        echo "ERROR: SHA-256 mismatch!" >&2
        echo "  Expected: ${EXPECTED_SHA256}" >&2
        echo "  Actual:   ${ACTUAL_SHA256}" >&2
        exit 1
    fi
    mv -f "${TMP_FILE}" "${OUT_FILE}"
    echo "==> OK! Verified ${OUT_FILE} (SHA-256: ${ACTUAL_SHA256})."
else
    mv -f "${TMP_FILE}" "${OUT_FILE}"
    echo "==> Downloaded ${OUT_FILE} (no .sha256 sidecar for tag '${TAG}', SHA-256: ${ACTUAL_SHA256})."
fi

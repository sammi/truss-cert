#!/usr/bin/env bash
set -euo pipefail

# Truss Enterprise Certificate Installer for macOS (v0.9.13)
EXPECTED_SHA256="DB9AB050A3F014E46BCBADF9A8E4C90CBF2057F933F12125AAD9879C995C0557"
EXPECTED_SUBJECT="CN=Truss Enterprise Root CA,O=Truss Platform Inc."
SYSTEM_KEYCHAIN="/Library/Keychains/System.keychain"
SCRIPT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
PACK_DIR="$(CDPATH= cd -- "${SCRIPT_DIR}/.." && pwd)"
CERT_PATH="${PACK_DIR}/truss-enterprise-root.cer"

install_truss_cert() {
  (cd "$PACK_DIR" && shasum -a 256 -c checksums.sha256)

  if [[ ! -f "$CERT_PATH" ]]; then
    echo "[truss-cert] Certificate not found: $CERT_PATH" >&2
    exit 1
  fi

  security add-trusted-cert -d -r trustRoot -k "$SYSTEM_KEYCHAIN" "$CERT_PATH"

  if ! security find-certificate -a -Z "$SYSTEM_KEYCHAIN" | grep -qi "SHA-256 hash: ${EXPECTED_SHA256}"; then
    echo "[truss-cert] Expected enterprise root certificate (${EXPECTED_SHA256}) not found in ${SYSTEM_KEYCHAIN}" >&2
    exit 1
  fi

  echo "[truss-cert] Installed and verified ${EXPECTED_SHA256} (${EXPECTED_SUBJECT}) in ${SYSTEM_KEYCHAIN}"
}

install_truss_cert

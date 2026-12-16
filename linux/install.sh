#!/usr/bin/env sh
# Truss Enterprise Certificate Installer for Linux (v0.9.13)
set -eu

SCRIPT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
PACK_DIR="$(CDPATH= cd -- "${SCRIPT_DIR}/.." && pwd)"
PUBKEY_PATH="${SCRIPT_DIR}/truss-apt-release.asc"

install_truss_cert() {
  (cd "$PACK_DIR" && sha256sum -c checksums.sha256)
  install -d -m 0755 /usr/local/share/truss
  install -m 0644 "$PUBKEY_PATH" /usr/local/share/truss/truss-apt-release.asc
  install -d -m 0755 /etc/apt/sources.list.d
  install -m 0644 "${SCRIPT_DIR}/truss.sources" /etc/apt/sources.list.d/truss.sources
  rm -f "/etc/apt/sources.list.d/truss.list" "/etc/apt/sources.list.d/truss.list.bak"

  if command -v apt-get >/dev/null 2>&1; then
    apt-get update
  fi
}

install_truss_cert

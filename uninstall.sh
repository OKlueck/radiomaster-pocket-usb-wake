#!/usr/bin/env bash
set -euo pipefail

PREFIX="${PREFIX:-/usr/local}"
SCRIPT_NAME="radiomaster-pocket-usb-wake"
RULES_NAME="99-radiomaster-pocket-usb-wake.rules"

if [[ "${EUID}" -ne 0 ]]; then
  echo "Re-running uninstaller with sudo..."
  exec sudo env PREFIX="$PREFIX" "$0" "$@"
fi

rm -f "$PREFIX/bin/$SCRIPT_NAME"
rm -f "/etc/udev/rules.d/$RULES_NAME"
udevadm control --reload-rules
udevadm trigger || true

echo "Uninstalled $SCRIPT_NAME"

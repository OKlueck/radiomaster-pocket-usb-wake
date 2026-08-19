#!/usr/bin/env bash
set -euo pipefail

PREFIX="${PREFIX:-/usr/local}"
BIN_DIR="$PREFIX/bin"
RULES_DIR="/etc/udev/rules.d"
SCRIPT_NAME="radiomaster-pocket-usb-wake"
RULES_NAME="99-radiomaster-pocket-usb-wake.rules"

if [[ "${EUID}" -ne 0 ]]; then
  echo "Re-running installer with sudo..."
  exec sudo env PREFIX="$PREFIX" "$0" "$@"
fi

install -Dm755 "$SCRIPT_NAME" "$BIN_DIR/$SCRIPT_NAME"
install -Dm644 "$RULES_NAME" "$RULES_DIR/$RULES_NAME"

udevadm control --reload-rules
udevadm trigger || true

echo "Installed $BIN_DIR/$SCRIPT_NAME"
echo "Installed $RULES_DIR/$RULES_NAME"
echo
echo "Usage:"
echo "  $SCRIPT_NAME"
echo
echo "Unplug/replug the radio before use."

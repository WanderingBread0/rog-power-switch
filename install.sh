#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
INSTALL_BIN="/usr/local/bin/rog-power-switch"
INSTALL_DESKTOP="/usr/share/applications/rog-power-switch.desktop"

echo "Installing ROG Power Switch..."

sudo install -m 755 "$SCRIPT_DIR/rog-power-switch.sh" "$INSTALL_BIN"
sudo install -m 644 "$SCRIPT_DIR/rog-power-switch.desktop" "$INSTALL_DESKTOP"

echo "Done. Launch 'ROG Power Switch' from your application menu, or run: rog-power-switch"

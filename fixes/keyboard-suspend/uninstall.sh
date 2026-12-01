#!/usr/bin/env bash
# Remove the TB710FU pogo-keyboard suspend hook.
set -euo pipefail

if [ "$(id -u)" -ne 0 ]; then
    echo "Run as root: sudo $0" >&2
    exit 1
fi

TARGET="/usr/lib/systemd/system-sleep/tb-keyboard"

if [ -e "$TARGET" ]; then
    rm -f "$TARGET"
    echo "Removed: $TARGET"
else
    echo "Not installed: $TARGET"
fi

echo
echo "If you enabled automatic suspend, revert it manually:"
echo "  gsettings set org.gnome.settings-daemon.plugins.power sleep-inactive-battery-type 'nothing'"

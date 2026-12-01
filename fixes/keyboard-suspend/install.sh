#!/usr/bin/env bash
# Install the TB710FU pogo-keyboard suspend hook.
set -euo pipefail

if [ "$(id -u)" -ne 0 ]; then
    echo "Run as root: sudo $0" >&2
    exit 1
fi

HERE="$(cd -- "$(dirname -- "$0")" && pwd)"
SOURCE="$HERE/tb-keyboard"
TARGET="/usr/lib/systemd/system-sleep/tb-keyboard"

if [ ! -f "$SOURCE" ]; then
    echo "Missing $SOURCE" >&2
    exit 1
fi

install -d -m 755 /usr/lib/systemd/system-sleep
install -m 755 "$SOURCE" "$TARGET"

echo "Installed: $TARGET"
echo
echo "Optional automatic suspend on battery:"
echo "  gsettings set org.gnome.settings-daemon.plugins.power sleep-inactive-battery-type 'suspend'"
echo
echo "Test with: sudo systemctl suspend"
echo "Verify with: ./verify.sh"

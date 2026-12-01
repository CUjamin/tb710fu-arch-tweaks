#!/usr/bin/env bash
# Read-only checks for the TB710FU pogo-keyboard suspend fix.
set -uo pipefail

TARGET="/usr/lib/systemd/system-sleep/tb-keyboard"

echo "=== hook ==="
if [ -e "$TARGET" ]; then
    ls -l "$TARGET"
else
    echo "not installed: $TARGET"
fi

echo "=== module ==="
if command -v lsmod >/dev/null 2>&1; then
    lsmod | grep -i lenovo_keyboard || echo "lenovo_keyboard not loaded"
fi

echo "=== keyboard input ==="
grep -A5 -B1 -i 'Lenovo Keyboard' /proc/bus/input/devices 2>/dev/null \
    || echo "Lenovo keyboard input device not found"

echo "=== hook log ==="
journalctl -t tb-keyboard-sleep --since '30 min ago' --no-pager 2>/dev/null \
    || true

echo "=== suspend log ==="
journalctl -b --since '30 min ago' --no-pager 2>/dev/null \
    | grep -E 'PM: suspend|Device or resource busy|Reached target Sleep' \
    | tail -30 || true

# Testing a fix

Use this checklist before publishing a new fix.

## Baseline

Record the generic state before applying the fix:

```bash
uname -r
systemctl --version | head -1
cat /sys/class/power_supply/battery/status
cat /sys/class/power_supply/battery/capacity
```

Do not commit exact personal battery history or device identifiers.

## Apply

```bash
cd fixes/<slug>
sudo ./install.sh
```

If the fix needs a desktop setting, apply it manually and document it in the
fix README.

## Verify

Run the fix's `verify.sh` and the relevant system commands:

```bash
./verify.sh
journalctl -b --since '15 min ago' | grep -E 'PM: suspend|Device or resource busy'
```

For a suspend-related fix, also check:

```bash
journalctl -t <your-log-tag> --since '15 min ago'
grep -A5 -i '<device-name>' /proc/bus/input/devices
```

Expected results must be written in the fix README.

## Rollback

```bash
sudo ./uninstall.sh
```

Confirm that the previous behavior is restored.

## Before committing

- Remove personal paths, IPs, usernames, serials, MACs.
- Replace full logs with short relevant excerpts.
- Do not publish private diagnostic reports.
- Update the fix table in the top-level README.

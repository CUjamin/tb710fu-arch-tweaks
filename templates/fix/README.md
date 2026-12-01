# Fix title

> Device: Lenovo TB710FU  
> Tested kernel:  
> Status: experimental / tested

## Problem

Describe the symptom and the relevant generic log excerpt.

```text
<short sanitized log excerpt>
```

## Cause

Describe the root cause and what is intentionally not fixed.

## Files

- `install.sh`
- `uninstall.sh`
- `verify.sh`
- any hook/unit/config files

## Install

```bash
sudo ./install.sh
```

If an additional desktop setting is required, document it here and do not
apply it silently.

## Verify

```bash
./verify.sh
```

Expected output/log:

```text
<short expected excerpt>
```

## Rollback

```bash
sudo ./uninstall.sh
```

## Notes and limitations

- Scope:
- Known side effects:
- Not fixed:

## Sanitization checklist

- [ ] No IPs, hostnames, usernames, or personal home paths
- [ ] No serial numbers, MAC addresses, or Bluetooth identifiers
- [ ] No full private logs or diagnostic reports
- [ ] Log excerpts are short and generic

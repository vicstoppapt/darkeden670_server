# How to Restore Missing/Corrupted Zone Files

## Current Status

Your server is running but **many zones are not loading**:
- **~60 zone files are completely MISSING**
- **~12 zone files are CORRUPTED** (showing invalid version length)

## Quick Fix: Re-extract from Archive

If you have a `data.tar.gz` archive with clean zone files:

```bash
cd /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation
./scripts/fix/fix_zone_files.sh
```

This will:
1. Backup current data directory
2. Extract all zone files from archive
3. Set correct permissions

## Manual Fix: Copy from Original VM

If archive doesn't have clean files, copy from your original VM server:

### Step 1: On Original VM Server

```bash
# Create archive of all zone files
cd /path/to/your/data/directory
tar czf /tmp/zone_files_backup.tar.gz *.smp *.ssi

# Transfer to Windows machine (or directly to WSL if accessible)
# Use scp, rsync, or Windows file share
```

### Step 2: On WSL

```bash
cd /mnt/c/games/DarkEdenv670/DK670_Source/server/dev-workstation

# Extract zone files
tar xzf /path/to/zone_files_backup.tar.gz -C data/

# Set permissions
chmod 644 data/*.smp data/*.ssi
```

## Verification

After restoring files:

```bash
# 1. Check which zones are still missing/corrupted
./scripts/diagnose/analyze_missing_zones.sh

# 2. Restart server
pkill -f gameserver
./scripts/start/start_gameserver.sh

# 3. Check for zone loading errors
tail -f log/gameserver.log | grep -E "(ZONE INITIALIZATION|file does not exist|Invalid version)"
```

## Missing Zones List

Based on your server logs, these zones need files:
- Zones 13, 31-34, 41-44, 51-54, 61-64, 71-73, 81, 91-94
- Zones 1001, 1002, 1008, 1010
- Zones 1111-1113, 1124, 1126, 1201-1206, 1322-1323

**Critical castle zones:** 1205 (castle_pentanus) and 1206 (castle_hexserius)

## Notes

- **Binary-safe transfer required:** Always use `scp`, `rsync`, or `tar` for binary files
- **Avoid Windows Explorer copy:** Can corrupt binary files
- **Check file sizes:** Corrupted files may have wrong size
- **Server will continue:** Missing zones are skipped, but functionality is limited


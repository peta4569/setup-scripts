#!/bin/bash
# reshell-fix1.sh - Fix three latent bugs in /opt/reshell/lib/common.sh
# on the Re.Shell USB stick (run on kali2 with the stick plugged in).
#  1) Product-key decoder divided by 26; the key alphabet has 24 chars,
#     so the divisor must be 24 (extracted keys were wrong).
#  2) Non-NTFS mount line passed the device as -o options (never worked;
#     NTFS path was unaffected).
#  3) "[[ $?-eq 0 ]]" (missing space) made the read-only fallback always
#     report failure even when the ro mount succeeded.
set -u

TARGET=""
for f in /run/media/*/*/opt/reshell/lib/common.sh; do
    if [ -f "$f" ]; then TARGET="$f"; break; fi
done
if [ -z "$TARGET" ]; then
    echo "[x] Re.Shell USB not found. Is it plugged into kali2 and mounted?"
    exit 1
fi
echo "[*] Target: $TARGET"

sudo cp "$TARGET" "$TARGET.bak-20261128"
echo "[+] Backup: $TARGET.bak-20261128"

sudo sed -i 's|val / 26|val / 24|' "$TARGET"
sudo sed -i 's|mount -o "$dev" "$mountpoint"|mount "$dev" "$mountpoint"|' "$TARGET"
sudo sed -i 's|\[\[ $?-eq 0 \]\]|[[ $? -eq 0 ]]|' "$TARGET"

echo "== verify =="
grep -n "val / 24" "$TARGET"
grep -n 'mount "$dev" "$mountpoint"' "$TARGET"
grep -n '\$? -eq 0' "$TARGET"
if bash -n "$TARGET"; then echo "[✓] syntax OK"; else echo "[x] SYNTAX ERROR - restore the .bak file"; exit 1; fi
echo "FINISHED"

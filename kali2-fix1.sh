#!/bin/bash
# kali2 fix pack 1: stop hostapd flapping, enable touchpad tap-to-click
# (persistent via Xorg conf), install xinput + smartmontools, dump SSD SMART.
set -e

echo "== 1) stop hostapd (stale wlan1 config, flapping) =="
sudo systemctl disable --now hostapd || true
echo "hostapd: enabled=$(systemctl is-enabled hostapd 2>&1) active=$(systemctl is-active hostapd 2>&1)"

echo "== 2) touchpad tap-to-click, persistent =="
sudo tee /etc/X11/xorg.conf.d/30-touchpad-tapping.conf >/dev/null <<'EOF'
Section "InputClass"
    Identifier "touchpad-tapping"
    MatchIsTouchpad "on"
    Driver "libinput"
    Option "Tapping" "on"
EndSection
EOF
echo "wrote /etc/X11/xorg.conf.d/30-touchpad-tapping.conf"

echo "== 3) tools =="
sudo apt install -y xinput smartmontools

echo "== 4) SSD SMART (/dev/sda PLEXTOR) -> ~/smart-kali2.txt =="
sudo smartctl -H -A /dev/sda | tee ~/smart-kali2.txt || true

echo "ALL DONE"

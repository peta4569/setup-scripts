#!/bin/bash
# kali2 full upgrade: clears the 1,142-package backlog. Log -> ~/kali2-upgrade-log.txt
LOG=~/kali2-upgrade-log.txt
{
  echo "START $(date)"
  sudo apt update
  sudo DEBIAN_FRONTEND=noninteractive apt full-upgrade -y \
    -o Dpkg::Options::="--force-confdef" \
    -o Dpkg::Options::="--force-confold"
  sudo apt autoremove -y
  echo "upgradable left: $(LC_ALL=C apt list --upgradable 2>/dev/null | grep -c upgradable)"
  echo "dpkg audit:"
  dpkg --audit
  echo "FINISHED $(date)"
} 2>&1 | tee "$LOG"

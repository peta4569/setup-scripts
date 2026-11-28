#!/bin/bash
# kali2 full upgrade v2: clears the package backlog. Log -> ~/kali2-upgrade-log.txt
# NOTE: 'sudo VAR=x cmd' is rejected by kali2's sudoers (env not in env_keep),
# so DEBIAN_FRONTEND is passed via 'sudo env'.
LOG=~/kali2-upgrade-log.txt
{
  echo "START $(date)"
  sudo apt update
  sudo env DEBIAN_FRONTEND=noninteractive apt full-upgrade -y \
    -o Dpkg::Options::="--force-confdef" \
    -o Dpkg::Options::="--force-confold"
  echo "after full-upgrade: upgradable left: $(LC_ALL=C apt list --upgradable 2>/dev/null | grep -c upgradable)"
  sudo apt autoremove -y
  echo "upgradable left: $(LC_ALL=C apt list --upgradable 2>/dev/null | grep -c upgradable)"
  echo "dpkg audit:"
  dpkg --audit
  echo "FINISHED $(date)"
} 2>&1 | tee "$LOG"

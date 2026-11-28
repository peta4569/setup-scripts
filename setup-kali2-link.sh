#!/bin/bash
# kali2 link setup: enable SSH + register Muse's public key for the current user.
set -e
KEY='ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAINSsQHX906LWWiSKu/PjrZ3kxvqB98DkxrfeUDspAs8e hatch'
sudo systemctl enable --now ssh
mkdir -p ~/.ssh
touch ~/.ssh/authorized_keys
grep -qxF "$KEY" ~/.ssh/authorized_keys || echo "$KEY" >> ~/.ssh/authorized_keys
chmod 700 ~/.ssh
chmod 600 ~/.ssh/authorized_keys
echo "DONE: ssh enabled, Muse key registered for user $(whoami) on $(hostname)"

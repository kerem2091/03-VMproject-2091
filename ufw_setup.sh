#!/usr/bin/env bash
set -euo pipefail
sudo ufw allow OpenSSH
yes | sudo ufw enable
sudo ufw status verbose

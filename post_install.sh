#!/usr/bin/env bash
set -euo pipefail
sudo apt update
sudo apt -y upgrade
sudo apt -y install curl vim htop ufw
echo "[OK] Sistem güncellendi, temel paketler kuruldu."

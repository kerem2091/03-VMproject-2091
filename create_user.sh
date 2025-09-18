#!/usr/bin/env bash
set -euo pipefail
USER_NAME="${1:-}"
if [ -z "$USER_NAME" ]; then
  echo "Kullanım: sudo $0 <kullanici_adi>"
  exit 1
fi
id "$USER_NAME" >/dev/null 2>&1 || sudo adduser "$USER_NAME"
sudo usermod -aG sudo "$USER_NAME"
echo "[OK] $USER_NAME oluşturuldu ve sudo grubuna eklendi."

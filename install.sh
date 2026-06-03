#!/bin/bash
set -e
SCRIPT_DIR="$(dirname "$0")"

echo "=== Cài packages ==="
sudo apt update
while read pkg; do
    sudo apt install -y "$pkg"
done < "$SCRIPT_DIR/apps/packages.txt"

echo "=== Cài Zalo ==="
mkdir -p ~/Apps
ZALO_URL=$(curl -s https://api.github.com/repos/realdtn2/zalo-linux-2026/releases/latest \
  | grep "browser_download_url.*AppImage" \
  | cut -d '"' -f 4)
wget -O ~/Apps/Zalo.AppImage "$ZALO_URL"
chmod +x ~/Apps/Zalo.AppImage

echo "=== Copy fcitx5 config ==="
mkdir -p ~/.config/fcitx5
cp -r "$SCRIPT_DIR/configs/fcitx5/fcitx5/." ~/.config/fcitx5/

echo "=== Done! ==="

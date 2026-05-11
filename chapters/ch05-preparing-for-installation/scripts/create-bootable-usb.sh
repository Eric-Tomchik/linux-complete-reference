#!/usr/bin/env bash
# create-bootable-usb.sh — Create a bootable USB drive from an ISO
# Chapter 5: Preparing for Installation
# WARNING: This will ERASE the target USB drive!
set -euo pipefail

if [[ $# -lt 2 ]]; then
    echo "Usage: $0 <iso-file> <device>"
    echo "Example: $0 ubuntu-24.04-desktop-amd64.iso /dev/sdb"
    echo ""
    echo "Available block devices:"
    lsblk -d -o NAME,SIZE,TYPE,MODEL | grep disk
    exit 1
fi

ISO="$1"
DEVICE="$2"

if [[ ! -f "$ISO" ]]; then
    echo "Error: ISO file not found: $ISO"
    exit 1
fi

if [[ ! -b "$DEVICE" ]]; then
    echo "Error: Block device not found: $DEVICE"
    exit 1
fi

echo "WARNING: This will ERASE all data on $DEVICE"
echo "ISO: $ISO"
echo "Target: $DEVICE ($(lsblk -d -o SIZE "$DEVICE" | tail -1 | tr -d ' '))"
read -p "Are you sure? (yes/no): " confirm

if [[ "$confirm" != "yes" ]]; then
    echo "Aborted."
    exit 0
fi

echo "Writing ISO to $DEVICE..."
sudo dd if="$ISO" of="$DEVICE" bs=4M status=progress oflag=sync
echo "Done! USB drive is ready for booting."

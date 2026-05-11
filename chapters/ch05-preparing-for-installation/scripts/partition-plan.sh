#!/usr/bin/env bash
# partition-plan.sh — Display a recommended partition layout based on disk size
# Chapter 5: Preparing for Installation
set -euo pipefail

if [[ $# -lt 1 ]]; then
    echo "Usage: $0 <disk-size-in-GB>"
    echo "Example: $0 256"
    exit 1
fi

SIZE=$1

echo "=== Recommended Partition Layout for ${SIZE}GB Disk ==="
echo ""

if (( SIZE < 32 )); then
    echo "Minimal installation (server/embedded):"
    echo "  /boot/efi   512MB   FAT32   (EFI System Partition)"
    echo "  /boot       512MB   ext4    (Boot partition)"
    echo "  /           rest    ext4    (Root — no swap, use zram)"
elif (( SIZE < 128 )); then
    echo "Standard desktop installation:"
    echo "  /boot/efi   512MB   FAT32   (EFI System Partition)"
    echo "  /boot       1GB     ext4    (Boot partition)"
    echo "  swap        $(( SIZE / 16 ))GB     swap    (Swap partition)"
    echo "  /           rest    ext4    (Root + home combined)"
else
    echo "Full workstation / server installation:"
    echo "  /boot/efi   512MB   FAT32   (EFI System Partition)"
    echo "  /boot       1GB     ext4    (Boot partition)"
    echo "  swap        $(( SIZE / 32 ))GB     swap    (Swap partition)"
    echo "  /           50GB    ext4    (Root filesystem)"
    echo "  /home       rest    ext4    (Home directories)"
    echo ""
    echo "Optional LVM layout (recommended for servers):"
    echo "  /boot/efi   512MB   FAT32"
    echo "  /boot       1GB     ext4"
    echo "  [LVM PV]    rest"
    echo "    ├─ swap    $(( SIZE / 32 ))GB"
    echo "    ├─ root    50GB     ext4   /"
    echo "    ├─ var     20GB     ext4   /var"
    echo "    ├─ home    rest     ext4   /home"
    echo "    └─ (free space for future expansion)"
fi

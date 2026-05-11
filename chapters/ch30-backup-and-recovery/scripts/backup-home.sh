#!/usr/bin/env bash
# backup-home.sh — Backup home directory with rsync
# Chapter 30: Backup and Recovery
set -euo pipefail

SOURCE="${1:-$HOME}"
DEST="${2:-/tmp/backups}"
TIMESTAMP=$(date +%Y%m%d-%H%M%S)
BACKUP_DIR="$DEST/home-$TIMESTAMP"

echo "=== Home Directory Backup ==="
echo "Source: $SOURCE"
echo "Destination: $BACKUP_DIR"
echo ""

mkdir -p "$BACKUP_DIR"

rsync -avh --progress \
    --exclude='.cache' \
    --exclude='.local/share/Trash' \
    --exclude='snap' \
    --exclude='.npm' \
    --exclude='node_modules' \
    --exclude='.vagrant.d' \
    "$SOURCE/" "$BACKUP_DIR/"

echo ""
echo "✓ Backup complete!"
echo "Size: $(du -sh "$BACKUP_DIR" | cut -f1)"
echo "Location: $BACKUP_DIR"

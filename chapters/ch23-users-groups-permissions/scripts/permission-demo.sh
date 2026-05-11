#!/usr/bin/env bash
# permission-demo.sh — Demonstrate Linux permissions
# Chapter 23: Users, Groups, and Permissions
set -euo pipefail

DEMO_DIR="/tmp/perm-lab"
rm -rf "$DEMO_DIR"
mkdir -p "$DEMO_DIR"
cd "$DEMO_DIR"

echo "=== Linux Permissions Demo ==="
echo ""

# Create files with different permissions
echo "secret data" > secret.txt
echo "public data" > public.txt
echo '#!/bin/bash' > script.sh
echo 'echo "Hello!"' >> script.sh

chmod 600 secret.txt    # Owner read/write only
chmod 644 public.txt    # Owner rw, group/others read
chmod 755 script.sh     # Owner rwx, group/others rx

echo "── File Permissions ──"
ls -la "$DEMO_DIR"
echo ""

echo "── Numeric Notation ──"
stat -c '%a %n' "$DEMO_DIR"/*
echo ""

echo "── Special Permissions ──"
mkdir shared-dir
chmod 1777 shared-dir   # Sticky bit (like /tmp)
ls -ld shared-dir
echo "  1777 = sticky bit — only owner can delete their files"
echo ""

chmod 2775 shared-dir   # SGID
ls -ld shared-dir
echo "  2775 = SGID — new files inherit group ownership"
echo ""

echo "── umask ──"
echo "Current umask: $(umask)"
echo "Symbolic: $(umask -S)"
echo ""

echo "── ACL Example (if available) ──"
if command -v setfacl &>/dev/null; then
    setfacl -m u:nobody:r public.txt 2>/dev/null &&     getfacl public.txt 2>/dev/null || echo "ACLs not supported on this filesystem"
else
    echo "Install acl package: sudo apt install acl"
fi

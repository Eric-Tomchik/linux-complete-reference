#!/usr/bin/env bash
# gpg-quickstart.sh — GPG key generation and usage guide
# Chapter 40: Encryption and TLS
set -euo pipefail

echo "=== GPG Quick Start Guide ==="
echo ""
echo "── Generate a Key ──"
echo "  gpg --full-generate-key"
echo ""
echo "── List Keys ──"
echo "  gpg --list-keys"
echo "  gpg --list-secret-keys"
echo ""
echo "── Encrypt a File ──"
echo "  gpg -e -r recipient@email.com file.txt    # Asymmetric"
echo "  gpg -c file.txt                             # Symmetric (password)"
echo ""
echo "── Decrypt ──"
echo "  gpg -d file.txt.gpg > file.txt"
echo ""
echo "── Sign & Verify ──"
echo "  gpg --sign file.txt                  # Sign"
echo "  gpg --verify file.txt.gpg            # Verify"
echo "  gpg --clearsign file.txt             # Inline signature"
echo ""
echo "── Export/Import Keys ──"
echo "  gpg --export -a 'Name' > public.key"
echo "  gpg --export-secret-keys -a 'Name' > private.key"
echo "  gpg --import public.key"
echo ""

echo "── Current Keys ──"
gpg --list-keys 2>/dev/null || echo "No GPG keys found"

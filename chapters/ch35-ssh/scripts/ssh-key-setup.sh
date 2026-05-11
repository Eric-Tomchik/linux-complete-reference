#!/usr/bin/env bash
# ssh-key-setup.sh — Generate and configure SSH keys
# Chapter 35: SSH — Secure Shell
set -euo pipefail

KEY_TYPE="ed25519"
KEY_FILE="$HOME/.ssh/id_${KEY_TYPE}"

echo "=== SSH Key Setup ==="
echo ""

if [[ -f "$KEY_FILE" ]]; then
    echo "Key already exists: $KEY_FILE"
    echo "Fingerprint: $(ssh-keygen -lf "$KEY_FILE")"
else
    echo "Generating $KEY_TYPE key..."
    ssh-keygen -t "$KEY_TYPE" -f "$KEY_FILE" -C "$(whoami)@$(hostname)-$(date +%Y%m%d)"
    echo ""
    echo "✓ Key generated!"
fi

echo ""
echo "── Public Key (copy to remote server) ──"
cat "${KEY_FILE}.pub"
echo ""
echo "── Quick Copy Command ──"
echo "ssh-copy-id -i ${KEY_FILE}.pub user@remote-host"
echo ""
echo "── SSH Config Template ──"
cat << EOF
# Add to ~/.ssh/config
Host myserver
    HostName 192.168.1.100
    User admin
    IdentityFile ${KEY_FILE}
    Port 22
EOF

#!/usr/bin/env bash
# ssh-hardening.sh — Generate a hardened sshd_config
# Chapter 35: SSH — Secure Shell
set -euo pipefail

echo "=== SSH Hardening Configuration ==="
echo "# Save to: /etc/ssh/sshd_config.d/hardening.conf"
echo ""

cat << 'EOF'
# SSH Hardening Configuration
# /etc/ssh/sshd_config.d/hardening.conf

# Disable root login
PermitRootLogin no

# Use key authentication only
PasswordAuthentication no
PubkeyAuthentication yes
AuthenticationMethods publickey

# Disable empty passwords
PermitEmptyPasswords no

# Limit login attempts
MaxAuthTries 3
MaxSessions 3
LoginGraceTime 30

# Disable unused authentication methods
ChallengeResponseAuthentication no
KerberosAuthentication no
GSSAPIAuthentication no

# Protocol and cipher hardening
Protocol 2
KexAlgorithms curve25519-sha256@libssh.org,diffie-hellman-group16-sha512,diffie-hellman-group18-sha512
Ciphers chacha20-poly1305@openssh.com,aes256-gcm@openssh.com,aes128-gcm@openssh.com
MACs hmac-sha2-512-etm@openssh.com,hmac-sha2-256-etm@openssh.com

# Logging
LogLevel VERBOSE
SyslogFacility AUTH

# Misc hardening
X11Forwarding no
AllowTcpForwarding no
AllowAgentForwarding no
PermitTunnel no
PrintMotd no
TCPKeepAlive no
ClientAliveInterval 300
ClientAliveCountMax 2

# Restrict to specific users/groups (uncomment and customize)
# AllowUsers admin deploy
# AllowGroups ssh-users
EOF

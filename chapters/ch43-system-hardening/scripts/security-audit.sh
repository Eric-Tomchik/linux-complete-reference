#!/usr/bin/env bash
# security-audit.sh — Basic system security audit
# Chapter 43: System Hardening
set -euo pipefail

echo "=== System Security Audit ==="
echo "Date: $(date)"
echo "Host: $(hostname)"
echo ""

PASS=0
WARN=0
FAIL=0

check() {
    local desc="$1" result="$2"
    if [[ "$result" == "PASS" ]]; then
        echo "  ✓ PASS: $desc"
        ((PASS++))
    elif [[ "$result" == "WARN" ]]; then
        echo "  ⚠ WARN: $desc"
        ((WARN++))
    else
        echo "  ✗ FAIL: $desc"
        ((FAIL++))
    fi
}

echo "── SSH ──"
if [[ -f /etc/ssh/sshd_config ]]; then
    check "Root login disabled"         "$(grep -q '^PermitRootLogin no' /etc/ssh/sshd_config 2>/dev/null && echo PASS || echo WARN)"
    check "Password auth disabled"         "$(grep -q '^PasswordAuthentication no' /etc/ssh/sshd_config 2>/dev/null && echo PASS || echo WARN)"
fi

echo ""
echo "── Kernel ──"
check "ASLR enabled"     "$([[ $(sysctl -n kernel.randomize_va_space) -eq 2 ]] && echo PASS || echo FAIL)"

echo ""
echo "── Users ──"
EMPTY_PW=$(sudo awk -F: '($2 == "") {print $1}' /etc/shadow 2>/dev/null | wc -l)
check "No empty passwords"     "$([[ $EMPTY_PW -eq 0 ]] && echo PASS || echo FAIL)"

check "Root has password"     "$(sudo awk -F: '$1=="root" && $2!="*" && $2!="!" {print "set"}' /etc/shadow 2>/dev/null | grep -q set && echo PASS || echo WARN)"

echo ""
echo "── Filesystem ──"
check "/tmp has noexec"     "$(mount | grep '/tmp' | grep -q noexec && echo PASS || echo WARN)"

echo ""
echo "── Firewall ──"
check "Firewall active"     "$(sudo ufw status 2>/dev/null | grep -q 'active' && echo PASS ||        sudo firewall-cmd --state 2>/dev/null | grep -q running && echo PASS ||        sudo nft list ruleset 2>/dev/null | grep -q 'chain' && echo PASS || echo WARN)"

echo ""
echo "── Updates ──"
if command -v apt &>/dev/null; then
    UPDATES=$(apt list --upgradable 2>/dev/null | tail -n +2 | wc -l)
    check "System up to date ($UPDATES updates available)"         "$([[ $UPDATES -eq 0 ]] && echo PASS || echo WARN)"
fi

echo ""
echo "═══════════════════════════"
echo "  PASS: $PASS  WARN: $WARN  FAIL: $FAIL"
echo "═══════════════════════════"

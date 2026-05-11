#!/usr/bin/env bash
# kvm-check.sh — Check KVM/virtualization support
# Chapter 45: Virtualization
set -euo pipefail

echo "=== Virtualization Support Check ==="
echo ""

echo "── CPU Virtualization ──"
if grep -qE 'vmx|svm' /proc/cpuinfo; then
    TECH=$(grep -oE 'vmx|svm' /proc/cpuinfo | head -1)
    echo "✓ Hardware virtualization supported ($TECH)"
else
    echo "✗ No hardware virtualization support detected"
fi

echo ""
echo "── KVM ──"
if [[ -c /dev/kvm ]]; then
    echo "✓ KVM is available (/dev/kvm exists)"
else
    echo "✗ KVM not available (check BIOS settings or install kvm modules)"
fi

echo ""
echo "── Installed Virtualization Tools ──"
for tool in qemu-system-x86_64 virsh virt-install vboxmanage vagrant; do
    if command -v $tool &>/dev/null; then
        echo "  ✓ $tool: $($tool --version 2>/dev/null | head -1)"
    else
        echo "  ✗ $tool: not installed"
    fi
done

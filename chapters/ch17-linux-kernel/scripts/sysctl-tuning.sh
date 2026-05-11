#!/usr/bin/env bash
# sysctl-tuning.sh — Display and apply common kernel parameter tuning
# Chapter 17: The Linux Kernel
set -euo pipefail

show_current() {
    echo "=== Current Kernel Parameters ==="
    echo ""
    echo "── Memory ──"
    echo "vm.swappiness              = $(sysctl -n vm.swappiness)"
    echo "vm.dirty_ratio             = $(sysctl -n vm.dirty_ratio)"
    echo "vm.dirty_background_ratio  = $(sysctl -n vm.dirty_background_ratio)"
    echo "vm.overcommit_memory       = $(sysctl -n vm.overcommit_memory)"
    echo ""
    echo "── Network ──"
    echo "net.ipv4.ip_forward           = $(sysctl -n net.ipv4.ip_forward)"
    echo "net.ipv4.tcp_syncookies        = $(sysctl -n net.ipv4.tcp_syncookies 2>/dev/null || echo N/A)"
    echo "net.core.somaxconn             = $(sysctl -n net.core.somaxconn)"
    echo "net.ipv4.tcp_max_syn_backlog   = $(sysctl -n net.ipv4.tcp_max_syn_backlog 2>/dev/null || echo N/A)"
    echo ""
    echo "── Security ──"
    echo "kernel.randomize_va_space  = $(sysctl -n kernel.randomize_va_space)"
    echo "kernel.dmesg_restrict      = $(sysctl -n kernel.dmesg_restrict)"
}

generate_sysctl_conf() {
    cat << 'EOF'
# /etc/sysctl.d/99-custom.conf
# Common kernel parameter tuning

# ── Memory ──
vm.swappiness = 10                   # Prefer RAM over swap
vm.dirty_ratio = 20                  # Max dirty pages before sync
vm.dirty_background_ratio = 5        # Background sync threshold

# ── Network Performance ──
net.core.somaxconn = 65535           # Max socket listen backlog
net.core.netdev_max_backlog = 65535  # Max packets queued
net.ipv4.tcp_max_syn_backlog = 65535 # Max SYN queue length
net.ipv4.tcp_fin_timeout = 15        # Faster FIN timeout
net.ipv4.tcp_tw_reuse = 1           # Reuse TIME_WAIT sockets

# ── Security ──
net.ipv4.conf.all.rp_filter = 1     # Reverse path filtering
net.ipv4.icmp_echo_ignore_broadcasts = 1
kernel.randomize_va_space = 2        # Full ASLR
EOF
}

case "${1:-show}" in
    show)
        show_current
        ;;
    generate)
        generate_sysctl_conf
        ;;
    *)
        echo "Usage: $0 {show|generate}"
        echo "  show     — Display current kernel parameters"
        echo "  generate — Output a sysctl.conf template"
        ;;
esac

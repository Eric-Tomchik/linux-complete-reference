#!/usr/bin/env bash
# quiz.sh — Interactive self-test quiz for Linux: The Complete Reference
# Usage: ./quiz.sh [chapter_number]
#        ./quiz.sh          # Random questions from all chapters
#        ./quiz.sh 17       # Questions about Chapter 17 (The Linux Kernel)
set -euo pipefail

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

SCORE=0
TOTAL=0

ask() {
    local question="$1"
    local a="$2"
    local b="$3"
    local c="$4"
    local d="$5"
    local correct="$6"
    local explanation="${7:-}"

    ((TOTAL++))
    echo ""
    echo -e "${CYAN}Question $TOTAL:${NC} $question"
    echo "  A) $a"
    echo "  B) $b"
    echo "  C) $c"
    echo "  D) $d"
    echo ""
    read -p "Your answer (A/B/C/D): " answer

    answer=$(echo "$answer" | tr '[:lower:]' '[:upper:]')
    if [[ "$answer" == "$correct" ]]; then
        echo -e "${GREEN}✓ Correct!${NC}"
        ((SCORE++))
    else
        echo -e "${RED}✗ Incorrect. The answer is $correct.${NC}"
    fi
    if [[ -n "$explanation" ]]; then
        echo -e "${YELLOW}  → $explanation${NC}"
    fi
}

echo "╔═══════════════════════════════════════════════════════════╗"
echo "║   Linux: The Complete Reference — 2026 Edition Quiz     ║"
echo "╚═══════════════════════════════════════════════════════════╝"

CHAPTER="${1:-all}"

# ── Chapter 1: What Is Linux? ──
ch1() {
    ask "What is the Linux kernel?" \
        "A web browser" \
        "The core component that manages hardware resources" \
        "A desktop environment" \
        "A package manager" \
        "B" "The kernel is the core of the OS, managing CPU, memory, devices, and processes."

    ask "Who created Linux?" \
        "Richard Stallman" \
        "Dennis Ritchie" \
        "Linus Torvalds" \
        "Ken Thompson" \
        "C" "Linus Torvalds created the Linux kernel in 1991."
}

# ── Chapter 17: The Linux Kernel ──
ch17() {
    ask "What command shows loaded kernel modules?" \
        "modinfo" \
        "lsmod" \
        "insmod" \
        "dmesg" \
        "B" "lsmod reads /proc/modules to show currently loaded kernel modules."

    ask "What does 'sysctl -w vm.swappiness=10' do?" \
        "Sets swap partition size to 10GB" \
        "Reduces the kernel's tendency to use swap" \
        "Limits processes to 10 per user" \
        "Sets CPU frequency scaling" \
        "B" "vm.swappiness controls how aggressively the kernel swaps. Lower = prefer RAM."

    ask "What is DKMS used for?" \
        "Disk management" \
        "DNS configuration" \
        "Automatically rebuilding kernel modules after kernel updates" \
        "Docker container management" \
        "C" "Dynamic Kernel Module Support recompiles out-of-tree modules for new kernels."
}

# ── Chapter 23: Users & Permissions ──
ch23() {
    ask "What does chmod 755 mean?" \
        "Owner: rwx, Group: rx, Others: rx" \
        "Owner: rw, Group: rw, Others: r" \
        "Owner: rwx, Group: rwx, Others: rwx" \
        "Owner: rx, Group: rx, Others: rx" \
        "A" "7=rwx, 5=r-x, 5=r-x"

    ask "What does the sticky bit on a directory do?" \
        "Makes files immutable" \
        "Only file owners can delete their files in that directory" \
        "Encrypts the directory contents" \
        "Compresses files automatically" \
        "B" "The sticky bit (chmod +t) is used on /tmp so users can only delete their own files."

    ask "Which file stores hashed user passwords?" \
        "/etc/passwd" \
        "/etc/group" \
        "/etc/shadow" \
        "/etc/security" \
        "C" "/etc/shadow is readable only by root and stores password hashes."
}

# ── Chapter 26: Systemd ──
ch26() {
    ask "What command checks if a service is enabled at boot?" \
        "systemctl status svc" \
        "systemctl is-enabled svc" \
        "systemctl list-units" \
        "journalctl -u svc" \
        "B" "systemctl is-enabled checks whether a unit is enabled to start at boot."

    ask "What command shows boot time analysis?" \
        "systemctl boot" \
        "journalctl --boot-time" \
        "systemd-analyze" \
        "dmesg --time" \
        "C" "systemd-analyze shows firmware, loader, kernel, and userspace boot times."
}

# ── Chapter 35: SSH ──
ch35() {
    ask "What is the most secure SSH key type to generate today?" \
        "RSA 1024" \
        "DSA" \
        "ECDSA" \
        "Ed25519" \
        "D" "Ed25519 offers excellent security with small key sizes and fast operations."

    ask "Which SSH config directive disables password authentication?" \
        "PermitRootLogin no" \
        "PasswordAuthentication no" \
        "PubkeyAuthentication yes" \
        "ChallengeResponseAuthentication no" \
        "B" "PasswordAuthentication no forces key-based authentication only."
}

# ── Chapter 46: Containers ──
ch46() {
    ask "What is the key difference between containers and VMs?" \
        "Containers are always more secure" \
        "Containers share the host kernel; VMs have their own" \
        "VMs are faster than containers" \
        "Containers require more disk space" \
        "B" "Containers share the host OS kernel, making them lighter than VMs."

    ask "What does 'docker run -d' do?" \
        "Deletes a container" \
        "Downloads an image" \
        "Runs a container in detached (background) mode" \
        "Debugs a container" \
        "C" "The -d flag runs the container in the background."
}

# Run selected chapter or all
case "$CHAPTER" in
    1) ch1 ;;
    17) ch17 ;;
    23) ch23 ;;
    26) ch26 ;;
    35) ch35 ;;
    46) ch46 ;;
    all) ch1; ch17; ch23; ch26; ch35; ch46 ;;
    *) echo "Available chapters: 1, 17, 23, 26, 35, 46, or 'all'"; exit 1 ;;
esac

# ── Results ──
echo ""
echo "═══════════════════════════════════"
echo -e "  Score: ${GREEN}$SCORE${NC} / $TOTAL"
PCT=$((SCORE * 100 / TOTAL))
if (( PCT >= 80 )); then
    echo -e "  ${GREEN}Excellent! You know your Linux!${NC}"
elif (( PCT >= 60 )); then
    echo -e "  ${YELLOW}Good job! Review the chapters you missed.${NC}"
else
    echo -e "  ${RED}Keep studying — you'll get there!${NC}"
fi
echo "═══════════════════════════════════"

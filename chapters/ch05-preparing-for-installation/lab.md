# Lab 5: Preparing for Linux Installation

## Objective
Practice the pre-installation steps: checking hardware, planning partitions, and creating bootable media.

## Prerequisites
- A running Linux system (for checking hardware)
- A USB drive (optional, for bootable media exercise)

## Exercises

### Exercise 1: Hardware Assessment
```bash
chmod +x scripts/check-hardware.sh
./scripts/check-hardware.sh
```

Review the output:
1. Is your system UEFI or Legacy BIOS?
2. Do you have enough RAM for a desktop installation?
3. What storage devices are available?

### Exercise 2: Partition Planning
```bash
# Plan for a 256GB disk
./scripts/partition-plan.sh 256

# Plan for a 64GB disk
./scripts/partition-plan.sh 64

# Plan for a minimal 16GB disk
./scripts/partition-plan.sh 16
```

### Exercise 3: Verify an ISO (Download Required)
```bash
# Download Ubuntu ISO and checksum
wget https://releases.ubuntu.com/24.04/ubuntu-24.04-desktop-amd64.iso
wget https://releases.ubuntu.com/24.04/SHA256SUMS

# Verify checksum
sha256sum -c SHA256SUMS 2>/dev/null | grep ubuntu-24.04-desktop-amd64.iso
```

## Verification
- [ ] You know whether your system uses UEFI or Legacy BIOS
- [ ] You can plan an appropriate partition layout for your disk size
- [ ] You understand how to verify ISO integrity with checksums

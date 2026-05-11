# Linux Filesystem Comparison

## Quick Reference

| Filesystem | Best For | Max File Size | Max Volume | Snapshots | CoW | Compression |
|-----------|---------|---------------|------------|-----------|-----|-------------|
| **ext4** | General purpose | 16 TiB | 1 EiB | ✗ | ✗ | ✗ |
| **XFS** | Large files, enterprise | 8 EiB | 8 EiB | ✗ | ✗ | ✗ |
| **Btrfs** | Desktop, snapshots | 16 EiB | 16 EiB | ✓ | ✓ | ✓ |
| **ZFS** | Storage servers, NAS | 16 EiB | 256 ZiB | ✓ | ✓ | ✓ |
| **F2FS** | Flash/SSD/eMMC | 3.94 TiB | 16 TiB | ✗ | ✗ | ✓ |
| **tmpfs** | RAM-backed temp | (RAM) | (RAM) | ✗ | ✗ | ✗ |

## Detailed Comparison

### ext4
- **Strengths:** Stable, mature, universal support, fast fsck
- **Weaknesses:** No snapshots, no built-in compression, no checksums
- **Use when:** Default choice, general-purpose Linux installations
- **Default on:** Ubuntu, Debian, RHEL

### XFS
- **Strengths:** Excellent scalability, fast with large files, parallel I/O
- **Weaknesses:** Cannot shrink, no snapshots, slight overhead on small files
- **Use when:** Enterprise servers, databases, media storage, large filesystems
- **Default on:** RHEL 7+, Rocky Linux, AlmaLinux

### Btrfs
- **Strengths:** Snapshots, subvolumes, compression (zstd), checksums, send/receive
- **Weaknesses:** RAID 5/6 unstable, higher complexity, parity RAID not production-ready
- **Use when:** Desktop with rollback needs, development workstations, NAS
- **Default on:** Fedora, openSUSE

### ZFS
- **Strengths:** Data integrity (checksums), snapshots, replication, RAIDZ, dedup, compression
- **Weaknesses:** Not in mainline kernel (license), high memory usage, complex administration
- **Use when:** Storage servers, NAS, backup targets, data integrity critical
- **Note:** Available via OpenZFS (DKMS or built-in on Ubuntu)

### F2FS (Flash-Friendly File System)
- **Strengths:** Optimized for NAND flash, low write amplification
- **Weaknesses:** Less mature tooling, limited adoption
- **Use when:** SD cards, eMMC, USB drives, embedded systems

## Decision Flowchart

```
Need snapshots/rollback?
├─ Yes → Btrfs or ZFS
│   ├─ Enterprise storage / NAS → ZFS
│   └─ Desktop / development → Btrfs
└─ No
    ├─ Large files / database → XFS
    ├─ Flash storage → F2FS
    └─ General purpose → ext4
```

## Common Operations

```bash
# Check filesystem type
df -Th
lsblk -f
blkid

# Create filesystems
mkfs.ext4 /dev/sda1
mkfs.xfs /dev/sda1
mkfs.btrfs /dev/sda1

# Btrfs snapshots
btrfs subvolume snapshot /home /home/.snapshots/$(date +%Y%m%d)
btrfs subvolume list /

# Check filesystem health
fsck.ext4 -n /dev/sda1    # ext4 (read-only check)
xfs_repair -n /dev/sda1   # XFS (read-only check)
btrfs scrub start /mount   # Btrfs (online check)
zpool scrub poolname       # ZFS (online check)
```

# Lab 28: Storage Management and LVM

## Exercises

### Exercise 1: Storage Discovery
```bash
./scripts/storage-report.sh
lsblk -f
blkid
```

### Exercise 2: LVM Practice (in VM only!)
```bash
# Create a loop device for practice
dd if=/dev/zero of=/tmp/lvm-disk1 bs=1M count=200
dd if=/dev/zero of=/tmp/lvm-disk2 bs=1M count=200
LOOP1=$(sudo losetup -f --show /tmp/lvm-disk1)
LOOP2=$(sudo losetup -f --show /tmp/lvm-disk2)

# Create PVs, VG, and LVs
sudo pvcreate $LOOP1 $LOOP2
sudo vgcreate lab-vg $LOOP1 $LOOP2
sudo lvcreate -n data -L 150M lab-vg
sudo lvcreate -n logs -L 100M lab-vg

# Format and mount
sudo mkfs.ext4 /dev/lab-vg/data
sudo mkfs.ext4 /dev/lab-vg/logs
sudo mkdir -p /mnt/{data,logs}
sudo mount /dev/lab-vg/data /mnt/data
sudo mount /dev/lab-vg/logs /mnt/logs
df -h /mnt/data /mnt/logs

# Extend a volume
sudo lvextend -L +50M /dev/lab-vg/data
sudo resize2fs /dev/lab-vg/data

# Clean up
sudo umount /mnt/data /mnt/logs
sudo lvremove -f lab-vg
sudo vgremove lab-vg
sudo pvremove $LOOP1 $LOOP2
sudo losetup -d $LOOP1 $LOOP2
rm /tmp/lvm-disk1 /tmp/lvm-disk2
```

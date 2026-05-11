# Lab 17: Exploring the Linux Kernel

## Objective
Understand kernel version management, modules, and runtime parameters.

## Exercises

### Exercise 1: Kernel Information
```bash
./scripts/kernel-info.sh

# Explore /proc for kernel details
cat /proc/version
cat /proc/cmdline
cat /proc/meminfo | head -10
ls /proc/sys/kernel/ | head -20
```

### Exercise 2: Kernel Modules
```bash
# List loaded modules
lsmod | head -20

# Get info about a specific module
modinfo ext4

# Explore module dependencies
./scripts/module-explorer.sh ext4
```

### Exercise 3: sysctl Parameters
```bash
# View current settings
./scripts/sysctl-tuning.sh show

# Generate a tuning template
./scripts/sysctl-tuning.sh generate > /tmp/99-custom.conf
cat /tmp/99-custom.conf

# Apply temporarily (resets on reboot)
sudo sysctl -w vm.swappiness=10
sysctl vm.swappiness
```

### Exercise 4: DKMS (if available)
```bash
# Check if DKMS is installed
dkms status 2>/dev/null || echo "DKMS not installed"

# Install DKMS
sudo apt install -y dkms  # Debian/Ubuntu
```

## Verification
- [ ] You can identify your running kernel version
- [ ] You can list and inspect kernel modules
- [ ] You can read and modify sysctl parameters
- [ ] You understand the difference between temporary and persistent parameter changes

# Lab 1: Exploring Your Linux System

## Objective
Get familiar with your Linux environment by gathering system information and understanding the Linux architecture layers.

## Prerequisites
- A running Linux system (VM, bare metal, or WSL)
- Terminal access

## Exercises

### Exercise 1: System Discovery
Run each command and note what it tells you:
```bash
uname -a
cat /etc/os-release
hostname
whoami
id
```

**Questions:**
1. What kernel version are you running?
2. What distribution and version is installed?
3. What user are you logged in as? Are you root?

### Exercise 2: Exploring the Architecture
```bash
# Kernel layer
lsmod | head -20
cat /proc/version

# Hardware layer
lscpu
free -h
lsblk

# Process layer
ps aux | wc -l
top -bn1 | head -20
```

### Exercise 3: Run the Companion Script
```bash
chmod +x scripts/system-info.sh
./scripts/system-info.sh
```

Compare the output with your manual exploration above.

## Verification
You should be able to answer:
- [ ] What Linux distribution am I running?
- [ ] What is the kernel version?
- [ ] How many CPU cores does the system have?
- [ ] How much RAM is available?
- [ ] How many processes are currently running?

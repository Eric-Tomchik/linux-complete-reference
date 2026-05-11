# Linux: The Complete Reference — 2026 Edition

### Companion Repository

> **By Eric Tomchik** · Published by ArcLight Press · 59 Chapters · 519 Pages

This repository is the official companion to *Linux: The Complete Reference — 2026 Edition*. It provides working scripts, hands-on lab exercises, configuration examples, and errata for every chapter in the book.

---

## 🚀 Quick Start

```bash
# Clone the repository
git clone https://github.com/Eric-Tomchik/linux-complete-reference.git
cd linux-complete-reference

# Spin up the lab environment (requires Vagrant + VirtualBox)
cd labs/
vagrant up

# Or use Docker for lightweight labs
docker compose up -d
```

## 📁 Repository Structure

```
linux-complete-reference/
├── README.md                    ← You are here
├── ERRATA.md                    ← Known corrections (by edition)
├── CONTRIBUTING.md              ← How to report issues & contribute
├── chapters/
│   ├── ch01-what-is-linux/
│   │   ├── scripts/             ← Working scripts from the chapter
│   │   ├── configs/             ← Example configuration files
│   │   └── lab.md               ← Hands-on lab exercise
│   ├── ch02-history-of-linux/
│   └── ... (all 59 chapters)
├── labs/
│   ├── Vagrantfile              ← Multi-VM lab environment
│   ├── docker-compose.yml       ← Containerized labs
│   └── cloud-init/              ← Cloud instance provisioning
├── cheatsheets/                 ← Quick-reference guides
└── quizzes/                     ← Interactive self-test scripts
```

## 📖 Chapters

| # | Chapter | Scripts | Lab |
|---|---------|---------|-----|

### Part I: Foundations of Linux

| 1 | [What Is Linux?](chapters/ch01-what-is-linux/) | [Scripts](chapters/ch01-what-is-linux/scripts/) | [Lab](chapters/ch01-what-is-linux/lab.md) |
| 2 | [The History of Linux](chapters/ch02-history-of-linux/) | [Scripts](chapters/ch02-history-of-linux/scripts/) | [Lab](chapters/ch02-history-of-linux/lab.md) |
| 3 | [Open Source Software and Licensing](chapters/ch03-open-source-licensing/) | [Scripts](chapters/ch03-open-source-licensing/scripts/) | [Lab](chapters/ch03-open-source-licensing/lab.md) |

### Part II: Getting Started with Linux

| 4 | [Choosing a Linux Distribution](chapters/ch04-choosing-a-distro/) | [Scripts](chapters/ch04-choosing-a-distro/scripts/) | [Lab](chapters/ch04-choosing-a-distro/lab.md) |
| 5 | [Preparing for Installation](chapters/ch05-preparing-for-installation/) | [Scripts](chapters/ch05-preparing-for-installation/scripts/) | [Lab](chapters/ch05-preparing-for-installation/lab.md) |
| 6 | [Ubuntu](chapters/ch06-ubuntu/) | [Scripts](chapters/ch06-ubuntu/scripts/) | [Lab](chapters/ch06-ubuntu/lab.md) |
| 7 | [Debian](chapters/ch07-debian/) | [Scripts](chapters/ch07-debian/scripts/) | [Lab](chapters/ch07-debian/lab.md) |
| 8 | [Fedora](chapters/ch08-fedora/) | [Scripts](chapters/ch08-fedora/scripts/) | [Lab](chapters/ch08-fedora/lab.md) |
| 9 | [RHEL, AlmaLinux, and Rocky Linux](chapters/ch09-rhel-alma-rocky/) | [Scripts](chapters/ch09-rhel-alma-rocky/scripts/) | [Lab](chapters/ch09-rhel-alma-rocky/lab.md) |
| 10 | [Arch Linux](chapters/ch10-arch-linux/) | [Scripts](chapters/ch10-arch-linux/scripts/) | [Lab](chapters/ch10-arch-linux/lab.md) |
| 11 | [openSUSE](chapters/ch11-opensuse/) | [Scripts](chapters/ch11-opensuse/scripts/) | [Lab](chapters/ch11-opensuse/lab.md) |
| 12 | [Linux Mint](chapters/ch12-linux-mint/) | [Scripts](chapters/ch12-linux-mint/scripts/) | [Lab](chapters/ch12-linux-mint/lab.md) |
| 13 | [Manjaro](chapters/ch13-manjaro/) | [Scripts](chapters/ch13-manjaro/scripts/) | [Lab](chapters/ch13-manjaro/lab.md) |
| 14 | [Kali Linux](chapters/ch14-kali-linux/) | [Scripts](chapters/ch14-kali-linux/scripts/) | [Lab](chapters/ch14-kali-linux/lab.md) |
| 15 | [Other Notable Distributions](chapters/ch15-other-distros/) | [Scripts](chapters/ch15-other-distros/scripts/) | [Lab](chapters/ch15-other-distros/lab.md) |
| 16 | [Desktop Environments and Window Managers](chapters/ch16-desktop-environments/) | [Scripts](chapters/ch16-desktop-environments/scripts/) | [Lab](chapters/ch16-desktop-environments/lab.md) |

### Part III: Core System Concepts

| 17 | [The Linux Kernel](chapters/ch17-linux-kernel/) | [Scripts](chapters/ch17-linux-kernel/scripts/) | [Lab](chapters/ch17-linux-kernel/lab.md) |
| 18 | [The Linux Filesystem Hierarchy](chapters/ch18-filesystem-hierarchy/) | [Scripts](chapters/ch18-filesystem-hierarchy/scripts/) | [Lab](chapters/ch18-filesystem-hierarchy/lab.md) |
| 19 | [The Command Line Interface](chapters/ch19-command-line-interface/) | [Scripts](chapters/ch19-command-line-interface/scripts/) | [Lab](chapters/ch19-command-line-interface/lab.md) |
| 20 | [Essential Linux Commands](chapters/ch20-essential-commands/) | [Scripts](chapters/ch20-essential-commands/scripts/) | [Lab](chapters/ch20-essential-commands/lab.md) |
| 21 | [The Shell: Bash, Zsh, and Beyond](chapters/ch21-the-shell/) | [Scripts](chapters/ch21-the-shell/scripts/) | [Lab](chapters/ch21-the-shell/lab.md) |
| 22 | [Text Editors: Vim, Nano, and Emacs](chapters/ch22-text-editors/) | [Scripts](chapters/ch22-text-editors/scripts/) | [Lab](chapters/ch22-text-editors/lab.md) |
| 23 | [Users, Groups, and Permissions](chapters/ch23-users-groups-permissions/) | [Scripts](chapters/ch23-users-groups-permissions/scripts/) | [Lab](chapters/ch23-users-groups-permissions/lab.md) |
| 24 | [Package Management](chapters/ch24-package-management/) | [Scripts](chapters/ch24-package-management/scripts/) | [Lab](chapters/ch24-package-management/lab.md) |

### Part IV: System Administration

| 25 | [Process Management](chapters/ch25-process-management/) | [Scripts](chapters/ch25-process-management/scripts/) | [Lab](chapters/ch25-process-management/lab.md) |
| 26 | [Systemd and the Boot Process](chapters/ch26-systemd-boot-process/) | [Scripts](chapters/ch26-systemd-boot-process/scripts/) | [Lab](chapters/ch26-systemd-boot-process/lab.md) |
| 27 | [Advanced systemd Features](chapters/ch27-advanced-systemd/) | [Scripts](chapters/ch27-advanced-systemd/scripts/) | [Lab](chapters/ch27-advanced-systemd/lab.md) |
| 28 | [Storage Management and LVM](chapters/ch28-storage-management-lvm/) | [Scripts](chapters/ch28-storage-management-lvm/scripts/) | [Lab](chapters/ch28-storage-management-lvm/lab.md) |
| 29 | [System Logging](chapters/ch29-system-logging/) | [Scripts](chapters/ch29-system-logging/scripts/) | [Lab](chapters/ch29-system-logging/lab.md) |
| 30 | [Backup and Recovery](chapters/ch30-backup-and-recovery/) | [Scripts](chapters/ch30-backup-and-recovery/scripts/) | [Lab](chapters/ch30-backup-and-recovery/lab.md) |
| 31 | [Linux Troubleshooting and Debugging](chapters/ch31-troubleshooting-debugging/) | [Scripts](chapters/ch31-troubleshooting-debugging/scripts/) | [Lab](chapters/ch31-troubleshooting-debugging/lab.md) |

### Part V: Networking

| 32 | [Networking Fundamentals](chapters/ch32-networking-fundamentals/) | [Scripts](chapters/ch32-networking-fundamentals/scripts/) | [Lab](chapters/ch32-networking-fundamentals/lab.md) |
| 33 | [Network Configuration](chapters/ch33-network-configuration/) | [Scripts](chapters/ch33-network-configuration/scripts/) | [Lab](chapters/ch33-network-configuration/lab.md) |
| 34 | [DNS and DHCP Services](chapters/ch34-dns-and-dhcp/) | [Scripts](chapters/ch34-dns-and-dhcp/scripts/) | [Lab](chapters/ch34-dns-and-dhcp/lab.md) |
| 35 | [SSH — Secure Shell](chapters/ch35-ssh/) | [Scripts](chapters/ch35-ssh/scripts/) | [Lab](chapters/ch35-ssh/lab.md) |
| 36 | [Firewalls and Network Security](chapters/ch36-firewalls-network-security/) | [Scripts](chapters/ch36-firewalls-network-security/scripts/) | [Lab](chapters/ch36-firewalls-network-security/lab.md) |
| 37 | [File Sharing: NFS, Samba, and FTP](chapters/ch37-file-sharing-nfs-samba-ftp/) | [Scripts](chapters/ch37-file-sharing-nfs-samba-ftp/scripts/) | [Lab](chapters/ch37-file-sharing-nfs-samba-ftp/lab.md) |
| 38 | [Directory Services and LDAP](chapters/ch38-directory-services-ldap/) | [Scripts](chapters/ch38-directory-services-ldap/scripts/) | [Lab](chapters/ch38-directory-services-ldap/lab.md) |

### Part VI: Security

| 39 | [Authentication and PAM](chapters/ch39-authentication-pam/) | [Scripts](chapters/ch39-authentication-pam/scripts/) | [Lab](chapters/ch39-authentication-pam/lab.md) |
| 40 | [Encryption and TLS](chapters/ch40-encryption-tls/) | [Scripts](chapters/ch40-encryption-tls/scripts/) | [Lab](chapters/ch40-encryption-tls/lab.md) |
| 41 | [Linux Security Fundamentals](chapters/ch41-security-fundamentals/) | [Scripts](chapters/ch41-security-fundamentals/scripts/) | [Lab](chapters/ch41-security-fundamentals/lab.md) |
| 42 | [SELinux and AppArmor](chapters/ch42-selinux-apparmor/) | [Scripts](chapters/ch42-selinux-apparmor/scripts/) | [Lab](chapters/ch42-selinux-apparmor/lab.md) |
| 43 | [System Hardening](chapters/ch43-system-hardening/) | [Scripts](chapters/ch43-system-hardening/scripts/) | [Lab](chapters/ch43-system-hardening/lab.md) |
| 44 | [Security Tools and Penetration Testing](chapters/ch44-security-tools-pentesting/) | [Scripts](chapters/ch44-security-tools-pentesting/scripts/) | [Lab](chapters/ch44-security-tools-pentesting/lab.md) |

### Part VII: Advanced Topics

| 45 | [Virtualization](chapters/ch45-virtualization/) | [Scripts](chapters/ch45-virtualization/scripts/) | [Lab](chapters/ch45-virtualization/lab.md) |
| 46 | [Containers and Docker](chapters/ch46-containers-docker/) | [Scripts](chapters/ch46-containers-docker/scripts/) | [Lab](chapters/ch46-containers-docker/lab.md) |
| 47 | [Kubernetes and Container Orchestration](chapters/ch47-kubernetes/) | [Scripts](chapters/ch47-kubernetes/scripts/) | [Lab](chapters/ch47-kubernetes/lab.md) |
| 48 | [Configuration Management](chapters/ch48-configuration-management/) | [Scripts](chapters/ch48-configuration-management/scripts/) | [Lab](chapters/ch48-configuration-management/lab.md) |
| 49 | [Kernel Tuning and Performance Optimization](chapters/ch49-kernel-tuning-performance/) | [Scripts](chapters/ch49-kernel-tuning-performance/scripts/) | [Lab](chapters/ch49-kernel-tuning-performance/lab.md) |
| 50 | [Linux Observability and Performance Analysis](chapters/ch50-observability-performance/) | [Scripts](chapters/ch50-observability-performance/scripts/) | [Lab](chapters/ch50-observability-performance/lab.md) |
| 51 | [Shell Scripting](chapters/ch51-shell-scripting/) | [Scripts](chapters/ch51-shell-scripting/scripts/) | [Lab](chapters/ch51-shell-scripting/lab.md) |

### Part VIII: Development and Scripting

| 52 | [Git Version Control](chapters/ch52-git-version-control/) | [Scripts](chapters/ch52-git-version-control/scripts/) | [Lab](chapters/ch52-git-version-control/lab.md) |
| 53 | [DevOps Practices and CI/CD on Linux](chapters/ch53-devops-cicd/) | [Scripts](chapters/ch53-devops-cicd/scripts/) | [Lab](chapters/ch53-devops-cicd/lab.md) |

### Part IX: Linux in Production

| 54 | [Linux in the Cloud](chapters/ch54-linux-in-the-cloud/) | [Scripts](chapters/ch54-linux-in-the-cloud/scripts/) | [Lab](chapters/ch54-linux-in-the-cloud/lab.md) |
| 55 | [Web Servers](chapters/ch55-web-servers/) | [Scripts](chapters/ch55-web-servers/scripts/) | [Lab](chapters/ch55-web-servers/lab.md) |
| 56 | [Database Servers](chapters/ch56-database-servers/) | [Scripts](chapters/ch56-database-servers/scripts/) | [Lab](chapters/ch56-database-servers/lab.md) |
| 57 | [Email Servers](chapters/ch57-email-servers/) | [Scripts](chapters/ch57-email-servers/scripts/) | [Lab](chapters/ch57-email-servers/lab.md) |
| 58 | [High Availability and Load Balancing](chapters/ch58-high-availability/) | [Scripts](chapters/ch58-high-availability/scripts/) | [Lab](chapters/ch58-high-availability/lab.md) |
| 59 | [Performance Monitoring and Troubleshooting](chapters/ch59-performance-monitoring/) | [Scripts](chapters/ch59-performance-monitoring/scripts/) | [Lab](chapters/ch59-performance-monitoring/lab.md) |

## 🧪 Lab Environments

### Option 1: Vagrant (Full VMs)
Requires [Vagrant](https://www.vagrantup.com/) and [VirtualBox](https://www.virtualbox.org/).

```bash
cd labs/
vagrant up            # Start all VMs
vagrant ssh node1     # Connect to node1
vagrant destroy -f    # Clean up
```

**Included VMs:**
| VM | OS | Purpose |
|----|----|---------|
| `node1` | Ubuntu 24.04 | Primary workstation — general labs |
| `node2` | Rocky Linux 9 | RHEL-family labs, enterprise features |
| `node3` | Debian 12 | Server labs, networking |
| `node4` | Fedora 41 | Cutting-edge packages, Btrfs |

### Option 2: Docker Compose (Lightweight)
For chapters that don't require full VMs.

```bash
cd labs/
docker compose up -d
docker compose exec ubuntu bash
```

### Option 3: Cloud (AWS/GCP/Azure)
Use the cloud-init configs to provision instances:
```bash
# AWS example
aws ec2 run-instances \
  --image-id ami-0abcdef1234567890 \
  --user-data file://labs/cloud-init/ubuntu-lab.yml
```

## 📋 Cheatsheets

Quick-reference cards you can print or bookmark:
- [Essential Commands](cheatsheets/essential-commands.md)
- [Vim Quick Reference](cheatsheets/vim.md)
- [systemd & journalctl](cheatsheets/systemd.md)
- [Networking Commands](cheatsheets/networking.md)
- [Docker & Kubernetes](cheatsheets/containers.md)
- [File Permissions](cheatsheets/permissions.md)
- [Package Managers](cheatsheets/package-managers.md)
- [Filesystem Comparison](cheatsheets/filesystem-comparison.md)

## 🔍 Errata

Found an error in the book? Check [ERRATA.md](ERRATA.md) first, then [open an issue](https://github.com/Eric-Tomchik/linux-complete-reference/issues/new?template=errata.md) if it's not listed.

## 🤝 Contributing

Contributions are welcome! See [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines. You can:
- Report errors via Issues
- Submit script improvements via Pull Requests
- Suggest new lab exercises
- Share your own configuration examples

## 📜 License

Scripts and configurations in this repository are licensed under the [MIT License](LICENSE).

The book content (*Linux: The Complete Reference — 2026 Edition*) is © 2026 Eric Tomchik / ArcLight Press. All rights reserved.

---

<p align="center">
  <em>Built with 🐧 by Eric Tomchik</em>
</p>

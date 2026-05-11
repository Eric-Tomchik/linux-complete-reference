# Lab 36: Firewalls

## Exercises

### Exercise 1: Check Current Firewall
```bash
./scripts/firewall-status.sh
```

### Exercise 2: UFW Practice
```bash
# Review the setup script
./scripts/ufw-setup.sh

# In a VM, apply it:
# ./scripts/ufw-setup.sh apply
```

### Exercise 3: nftables
```bash
# Basic nftables ruleset
sudo nft add table inet filter
sudo nft add chain inet filter input { type filter hook input priority 0 \; policy drop \; }
sudo nft add rule inet filter input ct state established,related accept
sudo nft add rule inet filter input iif lo accept
sudo nft add rule inet filter input tcp dport 22 accept
sudo nft list ruleset
```

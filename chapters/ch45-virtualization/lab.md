# Lab 45: Virtualization

## Exercises

### Exercise 1: Check Support
```bash
./scripts/kvm-check.sh
```

### Exercise 2: Create a VM with QEMU/KVM
```bash
# Install KVM
sudo apt install -y qemu-kvm libvirt-daemon-system virtinst

# Create a VM
virt-install --name test-vm \
    --ram 1024 --vcpus 1 \
    --disk size=10 \
    --os-variant ubuntu22.04 \
    --cdrom /path/to/ubuntu.iso \
    --graphics vnc

# Manage VMs
virsh list --all
virsh start test-vm
virsh console test-vm
virsh shutdown test-vm
virsh destroy test-vm
virsh undefine test-vm
```

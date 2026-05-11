# Lab 40: Encryption and TLS

## Exercises

### Exercise 1: Self-Signed Certificate
```bash
mkdir -p /tmp/tls-lab
./scripts/generate-self-signed-cert.sh myserver.local 365 /tmp/tls-lab
openssl x509 -in /tmp/tls-lab/myserver.local.crt -noout -text
```

### Exercise 2: GPG
```bash
./scripts/gpg-quickstart.sh

# Encrypt and decrypt a file
echo "Secret message" > /tmp/secret.txt
gpg -c /tmp/secret.txt               # Enter a passphrase
gpg -d /tmp/secret.txt.gpg           # Decrypt
```

### Exercise 3: LUKS (VM only!)
```bash
# Create an encrypted volume
dd if=/dev/zero of=/tmp/encrypted.img bs=1M count=100
sudo cryptsetup luksFormat /tmp/encrypted.img
sudo cryptsetup open /tmp/encrypted.img encrypted-vol
sudo mkfs.ext4 /dev/mapper/encrypted-vol
sudo mount /dev/mapper/encrypted-vol /mnt
# ... use it ...
sudo umount /mnt
sudo cryptsetup close encrypted-vol
```

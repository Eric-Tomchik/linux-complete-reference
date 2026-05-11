# Lab 6: Ubuntu Essentials

## Objective
Master Ubuntu package management and post-install configuration.

## Exercises

### Exercise 1: Package Management with APT
```bash
# Update and explore
sudo apt update
apt list --upgradable

# Search for a package
apt search nginx
apt show nginx

# Install, verify, and remove
sudo apt install -y cowsay
cowsay "Hello from Ubuntu!"
dpkg -L cowsay
sudo apt remove cowsay
```

### Exercise 2: Ubuntu Repositories
```bash
# View current repositories
cat /etc/apt/sources.list.d/ubuntu.sources

# Add a PPA (example: Fish shell)
sudo add-apt-repository ppa:fish-shell/release-3
sudo apt update
apt show fish

# Remove PPA when done
sudo add-apt-repository --remove ppa:fish-shell/release-3
```

### Exercise 3: Snap Packages
```bash
snap list
snap find "text editor"
sudo snap install micro --classic
micro --version
sudo snap remove micro
```

## Verification
- [ ] You can search, install, and remove packages with APT
- [ ] You understand the difference between `remove` and `purge`
- [ ] You can add and remove PPAs

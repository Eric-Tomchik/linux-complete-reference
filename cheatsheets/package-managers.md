# Package Managers Cheatsheet

## Cross-Reference Table

| Action | APT (Debian/Ubuntu) | DNF (Fedora/RHEL) | Pacman (Arch) | Zypper (openSUSE) |
|--------|--------------------|--------------------|---------------|-------------------|
| Update index | `apt update` | `dnf check-update` | `pacman -Sy` | `zypper refresh` |
| Upgrade all | `apt upgrade` | `dnf upgrade` | `pacman -Syu` | `zypper update` |
| Install | `apt install pkg` | `dnf install pkg` | `pacman -S pkg` | `zypper install pkg` |
| Remove | `apt remove pkg` | `dnf remove pkg` | `pacman -R pkg` | `zypper remove pkg` |
| Remove + deps | `apt autoremove` | `dnf autoremove` | `pacman -Rs pkg` | `zypper rm -u pkg` |
| Purge (+ config) | `apt purge pkg` | `dnf remove pkg` | `pacman -Rns pkg` | `zypper rm -u pkg` |
| Search | `apt search pkg` | `dnf search pkg` | `pacman -Ss pkg` | `zypper search pkg` |
| Info | `apt show pkg` | `dnf info pkg` | `pacman -Si pkg` | `zypper info pkg` |
| List installed | `dpkg -l` | `dnf list installed` | `pacman -Q` | `zypper se -i` |
| Files in pkg | `dpkg -L pkg` | `rpm -ql pkg` | `pacman -Ql pkg` | `rpm -ql pkg` |
| Which pkg owns file | `dpkg -S /path` | `dnf provides /path` | `pacman -Qo /path` | `zypper se --provides /path` |
| Clean cache | `apt clean` | `dnf clean all` | `pacman -Sc` | `zypper clean` |

## Universal Formats

### Snap
```bash
snap find name          # Search
snap install name       # Install
snap list               # List installed
snap refresh            # Update all
snap remove name        # Remove
```

### Flatpak
```bash
flatpak search name     # Search
flatpak install name    # Install
flatpak list            # List installed
flatpak update          # Update all
flatpak uninstall name  # Remove
```

### AppImage
```bash
chmod +x app.AppImage   # Make executable
./app.AppImage           # Run directly
```

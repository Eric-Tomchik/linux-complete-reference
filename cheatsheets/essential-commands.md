# Essential Linux Commands Cheatsheet

## Navigation
| Command | Description |
|---------|-------------|
| `pwd` | Print working directory |
| `ls -la` | List all files with details |
| `cd /path` | Change directory |
| `cd -` | Go to previous directory |
| `cd ~` | Go to home directory |
| `tree -L 2` | Show directory tree (2 levels) |

## File Operations
| Command | Description |
|---------|-------------|
| `cp src dst` | Copy file |
| `cp -r src/ dst/` | Copy directory recursively |
| `mv src dst` | Move/rename |
| `rm file` | Delete file |
| `rm -rf dir/` | Delete directory recursively |
| `mkdir -p a/b/c` | Create nested directories |
| `touch file` | Create empty file / update timestamp |
| `ln -s target link` | Create symbolic link |

## Viewing Files
| Command | Description |
|---------|-------------|
| `cat file` | Print entire file |
| `less file` | Paginated viewer |
| `head -n 20 file` | First 20 lines |
| `tail -n 20 file` | Last 20 lines |
| `tail -f file` | Follow file (live updates) |
| `wc -l file` | Count lines |

## Searching
| Command | Description |
|---------|-------------|
| `grep pattern file` | Search in file |
| `grep -r pattern dir/` | Search recursively |
| `grep -i pattern file` | Case-insensitive |
| `find / -name "*.conf"` | Find files by name |
| `find / -size +100M` | Find files by size |
| `find / -mtime -7` | Modified in last 7 days |
| `which command` | Find command location |
| `locate filename` | Fast file search (needs updatedb) |

## Text Processing
| Command | Description |
|---------|-------------|
| `sort file` | Sort lines |
| `uniq` | Remove adjacent duplicates |
| `cut -d: -f1 file` | Extract field |
| `awk '{print $1}' file` | Print first column |
| `sed 's/old/new/g' file` | Find and replace |
| `tr 'a-z' 'A-Z'` | Translate characters |

## System Information
| Command | Description |
|---------|-------------|
| `uname -a` | Kernel info |
| `hostname` | System hostname |
| `uptime` | System uptime and load |
| `free -h` | Memory usage |
| `df -h` | Disk usage |
| `lsblk` | Block devices |
| `lscpu` | CPU info |
| `ip addr` | Network interfaces |

## Process Management
| Command | Description |
|---------|-------------|
| `ps aux` | All processes |
| `top` / `htop` | Interactive process viewer |
| `kill PID` | Send SIGTERM |
| `kill -9 PID` | Force kill (SIGKILL) |
| `bg` / `fg` | Background/foreground job |
| `jobs` | List background jobs |
| `nohup cmd &` | Run immune to hangups |

## Permissions
| Command | Description |
|---------|-------------|
| `chmod 755 file` | Set permissions (rwxr-xr-x) |
| `chmod +x file` | Add execute permission |
| `chown user:group file` | Change ownership |
| `chown -R user dir/` | Recursive ownership change |

## Network
| Command | Description |
|---------|-------------|
| `ip addr` | Show IP addresses |
| `ip route` | Show routing table |
| `ss -tlnp` | Show listening ports |
| `ping host` | Test connectivity |
| `curl URL` | HTTP request |
| `wget URL` | Download file |
| `dig domain` | DNS lookup |
| `traceroute host` | Trace network path |

## Compression
| Command | Description |
|---------|-------------|
| `tar czf arch.tar.gz dir/` | Create gzip archive |
| `tar xzf arch.tar.gz` | Extract gzip archive |
| `tar cjf arch.tar.bz2 dir/` | Create bzip2 archive |
| `zip -r arch.zip dir/` | Create zip archive |
| `unzip arch.zip` | Extract zip archive |

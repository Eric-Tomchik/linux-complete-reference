# Networking Commands Cheatsheet

## IP Configuration
| Command | Description |
|---------|-------------|
| `ip addr` | Show all interfaces and IPs |
| `ip addr show eth0` | Show specific interface |
| `ip addr add 10.0.0.1/24 dev eth0` | Add IP address |
| `ip addr del 10.0.0.1/24 dev eth0` | Remove IP address |
| `ip link set eth0 up` | Bring interface up |
| `ip link set eth0 down` | Bring interface down |

## Routing
| Command | Description |
|---------|-------------|
| `ip route` | Show routing table |
| `ip route add 10.0.0.0/24 via 192.168.1.1` | Add static route |
| `ip route del 10.0.0.0/24` | Delete route |
| `ip route add default via 192.168.1.1` | Set default gateway |
| `traceroute host` | Trace route to host |
| `mtr host` | Combined ping + traceroute |

## DNS
| Command | Description |
|---------|-------------|
| `dig example.com` | DNS lookup |
| `dig example.com MX` | Query MX records |
| `dig @8.8.8.8 example.com` | Use specific DNS server |
| `nslookup example.com` | Simple DNS lookup |
| `host example.com` | DNS lookup (simple output) |
| `resolvectl status` | systemd-resolved status |
| `cat /etc/resolv.conf` | DNS configuration |

## Ports & Connections
| Command | Description |
|---------|-------------|
| `ss -tlnp` | Listening TCP ports |
| `ss -ulnp` | Listening UDP ports |
| `ss -tnp` | Active TCP connections |
| `ss -s` | Socket statistics summary |
| `lsof -i :80` | Process using port 80 |
| `lsof -i tcp` | All TCP connections |

## Diagnostics
| Command | Description |
|---------|-------------|
| `ping -c 4 host` | Test connectivity |
| `ping6 host` | IPv6 ping |
| `curl -v URL` | HTTP request (verbose) |
| `curl -I URL` | HTTP headers only |
| `wget URL` | Download file |
| `nc -zv host port` | Test TCP port |
| `nc -l 8080` | Listen on port |
| `tcpdump -i eth0` | Capture packets |
| `tcpdump -i eth0 port 80` | Capture HTTP traffic |
| `tcpdump -w capture.pcap` | Save to file |

## Network Scanning
| Command | Description |
|---------|-------------|
| `nmap host` | Port scan |
| `nmap -sn 192.168.1.0/24` | Ping sweep |
| `nmap -sV host` | Service version detection |
| `arp -a` | ARP table |
| `ip neigh` | Neighbor table (ARP + NDP) |

## Configuration Files
| File | Purpose |
|------|---------|
| `/etc/hostname` | System hostname |
| `/etc/hosts` | Local DNS overrides |
| `/etc/resolv.conf` | DNS servers |
| `/etc/network/interfaces` | Debian network config |
| `/etc/netplan/*.yaml` | Ubuntu network config |
| `/etc/sysconfig/network-scripts/` | RHEL network config |

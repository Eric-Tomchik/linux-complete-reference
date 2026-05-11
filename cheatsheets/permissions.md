# File Permissions Cheatsheet

## Permission Bits
```
  Owner  Group  Others
  rwx    rwx    rwx
  421    421    421
```

## Numeric (Octal) Values
| # | Permission | Symbol |
|---|-----------|--------|
| 0 | None | `---` |
| 1 | Execute | `--x` |
| 2 | Write | `-w-` |
| 3 | Write + Execute | `-wx` |
| 4 | Read | `r--` |
| 5 | Read + Execute | `r-x` |
| 6 | Read + Write | `rw-` |
| 7 | Read + Write + Execute | `rwx` |

## Common Permission Sets
| Numeric | Symbolic | Use Case |
|---------|----------|----------|
| `644` | `rw-r--r--` | Regular files |
| `755` | `rwxr-xr-x` | Executable files, directories |
| `700` | `rwx------` | Private directories |
| `600` | `rw-------` | Private files (SSH keys) |
| `666` | `rw-rw-rw-` | World-writable files (rare) |
| `777` | `rwxrwxrwx` | World-writable (avoid!) |
| `750` | `rwxr-x---` | Group-accessible directories |
| `640` | `rw-r-----` | Group-readable files |

## Special Permissions
| Bit | Numeric | Symbol | Effect |
|-----|---------|--------|--------|
| SUID | `4xxx` | `rws` on owner | Execute as file owner |
| SGID | `2xxx` | `rws` on group | Execute as file group / inherit dir group |
| Sticky | `1xxx` | `rwt` on others | Only owner can delete (e.g., /tmp) |

## Commands
```bash
# chmod — Change permissions
chmod 755 file              # Numeric
chmod u+x file              # Add execute for owner
chmod g-w file              # Remove write for group
chmod o= file               # Remove all for others
chmod a+r file              # Add read for all
chmod -R 755 dir/           # Recursive

# chown — Change ownership
chown user file             # Change owner
chown user:group file       # Change owner and group
chown :group file           # Change group only
chown -R user:group dir/    # Recursive

# umask — Default permissions
umask                       # Show current umask
umask 022                   # Set umask (files: 644, dirs: 755)
umask 077                   # Restrictive (files: 600, dirs: 700)

# ACLs — Extended permissions
getfacl file                # Show ACLs
setfacl -m u:user:rw file   # Add user ACL
setfacl -m g:group:r file   # Add group ACL
setfacl -x u:user file      # Remove user ACL
setfacl -b file             # Remove all ACLs
```

## Default Permissions
```
New files:       666 - umask = result
New directories: 777 - umask = result

With umask 022:
  Files:       666 - 022 = 644 (rw-r--r--)
  Directories: 777 - 022 = 755 (rwxr-xr-x)
```

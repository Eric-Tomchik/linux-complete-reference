# Vim Quick Reference

## Modes
| Key | Mode | Purpose |
|-----|------|---------|
| `Esc` | Normal | Navigate, delete, copy |
| `i` | Insert | Type text (before cursor) |
| `a` | Insert | Type text (after cursor) |
| `v` | Visual | Select text |
| `V` | Visual Line | Select lines |
| `:` | Command | Run commands |

## Navigation (Normal Mode)
| Key | Action |
|-----|--------|
| `h j k l` | Left, Down, Up, Right |
| `w` / `b` | Next / previous word |
| `0` / `$` | Start / end of line |
| `gg` / `G` | Start / end of file |
| `Ctrl+d/u` | Half-page down/up |
| `{` / `}` | Previous / next paragraph |
| `%` | Matching bracket |
| `:42` | Go to line 42 |

## Editing
| Key | Action |
|-----|--------|
| `i` / `a` | Insert before / after cursor |
| `I` / `A` | Insert at start / end of line |
| `o` / `O` | New line below / above |
| `x` | Delete character |
| `dd` | Delete line |
| `dw` | Delete word |
| `d$` / `D` | Delete to end of line |
| `cc` | Change entire line |
| `cw` | Change word |
| `r` | Replace single character |
| `u` | Undo |
| `Ctrl+r` | Redo |
| `.` | Repeat last command |

## Copy & Paste
| Key | Action |
|-----|--------|
| `yy` | Yank (copy) line |
| `yw` | Yank word |
| `p` / `P` | Paste after / before cursor |
| `"*y` | Yank to system clipboard |
| `"*p` | Paste from system clipboard |

## Search & Replace
| Command | Action |
|---------|--------|
| `/pattern` | Search forward |
| `?pattern` | Search backward |
| `n` / `N` | Next / previous match |
| `:%s/old/new/g` | Replace all in file |
| `:%s/old/new/gc` | Replace all with confirm |
| `:s/old/new/g` | Replace all in current line |

## File Operations
| Command | Action |
|---------|--------|
| `:w` | Save |
| `:q` | Quit |
| `:wq` or `:x` | Save and quit |
| `:q!` | Quit without saving |
| `:e file` | Open file |
| `:sp file` | Split horizontal |
| `:vsp file` | Split vertical |
| `Ctrl+w w` | Switch between splits |

## Useful Tricks
| Command | Action |
|---------|--------|
| `:set number` | Show line numbers |
| `:set paste` | Paste mode (no auto-indent) |
| `:noh` | Clear search highlight |
| `gg=G` | Auto-indent entire file |
| `Ctrl+n` | Auto-complete (insert mode) |
| `:!cmd` | Run shell command |
| `:r !cmd` | Insert command output |

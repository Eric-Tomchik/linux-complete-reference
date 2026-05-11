# Lab 21: Shell Mastery

## Exercises

### Exercise 1: Customize Your Shell
```bash
# View current settings
echo $PS1
echo $PATH

# Create useful aliases
alias ll="ls -lah"
alias gs="git status"
alias ..="cd .."

# Add to ~/.bashrc for persistence
echo 'alias ll="ls -lah"' >> ~/.bashrc
```

### Exercise 2: Bash vs Zsh Feature Comparison
```bash
./scripts/shell-comparison.sh
./scripts/bash-features.sh
```

### Exercise 3: Shell Configuration
```bash
# Bash
cat ~/.bashrc | head -30

# Explore shell options
shopt | head -20
set -o | head -20
```

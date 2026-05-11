# Lab 19: Mastering the Command Line

## Objective
Build fluency with navigation, file operations, redirection, and pipes.

## Exercises

### Exercise 1: Navigation Challenge
```bash
# Create this directory structure in ONE command
mkdir -p ~/lab19/{documents/{personal,work},projects/{python,bash},backups}

# Navigate using only cd, pwd, and ls
cd ~/lab19/projects/python
pwd
cd ../../documents/work
pwd
cd -    # Go back to previous directory
```

### Exercise 2: File Operations
```bash
cd ~/lab19
echo "Important data" > documents/work/report.txt
cp documents/work/report.txt backups/
ln -s documents/work/report.txt latest-report.txt
ls -la latest-report.txt
```

### Exercise 3: Pipes and Redirection
```bash
# Count files by extension in /etc
find /etc -type f 2>/dev/null | awk -F. '{print $NF}' | sort | uniq -c | sort -rn | head -10

# Find the 10 largest files in /var
sudo find /var -type f -exec du -h {} + 2>/dev/null | sort -rh | head -10
```

### Exercise 4: Run the Demos
```bash
./scripts/cli-essentials.sh
./scripts/redirection-demo.sh
```

## Cleanup
```bash
rm -rf ~/lab19
```

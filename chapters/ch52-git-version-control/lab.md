# Lab 52: Git Version Control

## Exercises

### Exercise 1: Create a Repository
```bash
mkdir /tmp/git-lab && cd /tmp/git-lab
git init
echo "# My Project" > README.md
git add README.md
git commit -m "Initial commit"
git log
```

### Exercise 2: Branching Workflow
```bash
git checkout -b feature/add-docs
echo "Documentation" > docs.md
git add docs.md
git commit -m "Add documentation"
git checkout main
git merge feature/add-docs
git log --graph --oneline
```

### Exercise 3: Handle Conflicts
```bash
# Create a conflict
git checkout -b branch-a
echo "Version A" > file.txt
git add file.txt && git commit -m "branch-a change"

git checkout main
echo "Version B" > file.txt
git add file.txt && git commit -m "main change"

git merge branch-a    # Conflict!
# Edit file.txt to resolve, then:
git add file.txt && git commit -m "Resolve conflict"
```

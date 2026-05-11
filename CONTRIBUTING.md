# Contributing

Thank you for helping improve this companion repository! Here's how you can contribute.

## Reporting Errata (Book Errors)

If you find an error in the printed book:

1. Check [ERRATA.md](ERRATA.md) — it may already be listed
2. Open a new issue using the **Errata** template
3. Include: page number, current text, corrected text

## Improving Scripts

1. Fork the repository
2. Create a feature branch: `git checkout -b improve-ch05-scripts`
3. Make your changes
4. Test your scripts on a clean system
5. Submit a Pull Request with a clear description

### Script Guidelines

- Use `#!/usr/bin/env bash` for portability
- Include a comment header explaining what the script does
- Use `set -euo pipefail` for error handling
- Add comments for non-obvious commands
- Test on at least one distribution mentioned in the chapter

## Adding Lab Exercises

Lab exercises should:
- Be self-contained (no dependencies outside the lab environment)
- Include clear setup and teardown instructions
- Have expected output or verification steps
- Work with the provided Vagrant/Docker environments

## Suggesting New Content

Open a Discussion thread for:
- New cheatsheet ideas
- Additional lab exercises
- Configuration examples you'd like to see
- Alternative approaches to chapter topics

## Code of Conduct

Be respectful, constructive, and helpful. We're all here to learn Linux.

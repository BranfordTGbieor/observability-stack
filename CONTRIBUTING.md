# Contributing to Observability Lab

Thank you for your interest in contributing to this project! This document provides guidelines and instructions for contributing.

## How to Contribute

### Reporting Issues

If you find a bug or have a suggestion:
1. Check if the issue already exists
2. Create a new issue with a clear title and description
3. Include steps to reproduce (for bugs)
4. Include your environment details (OS, Docker version, etc.)

### Submitting Changes

1. **Fork the repository**
2. **Create a feature branch**
   ```bash
   git checkout -b feature/your-feature-name
   ```
3. **Make your changes**
   - Follow existing code style
   - Add comments where necessary
   - Update documentation if needed
4. **Test your changes**
   ```bash
   docker-compose up -d
   # Verify everything works
   ```
5. **Commit your changes**
   ```bash
   git commit -m "Add: brief description of changes"
   ```
6. **Push to your fork**
   ```bash
   git push origin feature/your-feature-name
   ```
7. **Create a Pull Request**
   - Provide a clear description
   - Reference any related issues

## Code Style Guidelines

### Shell Scripts
- Use `#!/bin/bash` shebang
- Add comments explaining complex logic
- Use meaningful variable names
- Follow existing indentation (2 spaces)

### YAML Files
- Use 2-space indentation
- Add comments for clarity
- Keep configuration organized

### Documentation
- Use clear, concise language
- Include code examples where helpful
- Keep README files up to date

## Areas for Contribution

- Additional exporters
- New alert rules
- Grafana dashboards
- Documentation improvements
- Bug fixes
- Performance optimizations

## Questions?

Feel free to open an issue for questions or discussions.

Thank you for contributing! 🎉


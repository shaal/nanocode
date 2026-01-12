# Operational Learnings

This file contains accumulated learnings and patterns discovered during Ralph's iterations.
Update this file when you discover important patterns, gotchas, or best practices.

## Project Structure

```
ralph/
├── loop.sh              # Main orchestration script
├── PROMPT_plan.md       # Planning mode instructions
├── PROMPT_build.md      # Build mode instructions
├── AGENTS.md            # This file - operational learnings
├── IMPLEMENTATION_PLAN.md  # Current task list (persistent state)
├── specs/               # Specification files (one per feature/topic)
│   └── *.md
└── src/                 # Application source code
    └── ...
```

## Nanocode Tools Reference

Available tools for Ralph:

| Tool | Usage | Notes |
|------|-------|-------|
| `read(path, offset?, limit?)` | Read file contents | Use offset/limit for large files |
| `write(path, content)` | Write/overwrite file | Creates parent dirs if needed |
| `edit(path, old, new, all?)` | Find and replace | `old` must be unique unless `all=true` |
| `glob(pattern, path?)` | Find files | Returns newest first |
| `grep(pattern, path?, include?)` | Search content | Regex patterns, 50 match limit |
| `bash(cmd, timeout?)` | Run commands | 30s default timeout |

## Best Practices

### Reading Code
- Always `glob` before assuming file structure
- Use `grep` to find usages before modifying
- Read related files to understand patterns

### Writing Code
- Match existing indentation (spaces vs tabs)
- Follow naming conventions from the codebase
- Add imports at the top of files

### Editing Code
- Make `old` string unique with enough context
- Include surrounding lines if needed for uniqueness
- Use `all=true` for global renames

### Git Commits
- One logical change per commit
- Use conventional commit format
- Always validate before committing

## Common Patterns

### Python Web Server
```python
from http.server import HTTPServer, SimpleHTTPRequestHandler
# Port usually from env or config
```

### JavaScript/Node
```javascript
// Use ES modules if package.json has "type": "module"
import express from 'express';
```

### File Paths
- Always use forward slashes in code
- Use `os.path.join` in Python
- Use `path.join` in Node.js

## Known Issues

Document any recurring issues here:

1. **Issue**: [Description]
   **Solution**: [How to handle it]

## Performance Tips

1. Minimize API calls - batch reads when possible
2. Use `glob` patterns efficiently
3. Keep edit strings focused and minimal

## Security Reminders

1. Never commit secrets or API keys
2. Validate user input
3. Use parameterized queries for databases
4. Sanitize output to prevent XSS

---

*Last updated: Add timestamp when you update this file*

# Contributing

## Development Setup

1. Open the project root.
2. Run the app with `start-app.bat` or `run.py`.
3. Run tests before pushing:

```powershell
& "C:\Users\HP\.cache\codex-runtimes\codex-primary-runtime\dependencies\python\python.exe" -m unittest discover -s tests -v
```

## Project Standards

- Keep the app dependency-light unless there is a clear benefit.
- Preserve the layered structure:
  - `app/core` for domain logic
  - `app/repositories` for data access
  - `app/services` for workflows
  - `app/static` and `app/templates` for UI
- Add or update tests for backend behavior changes.
- Keep auditability and human review intact.

## Pull Requests

- Describe what changed and why.
- Include test evidence.
- Call out any impacts to deployment, database schema, or user workflow.

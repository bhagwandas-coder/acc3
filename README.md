# Intelligent Bank Feed Coding System

Deployable web application for managing API-free bookkeeping automation workflows for Xero and MYOB. The app includes:

- a layered Python backend with REST APIs
- SQLite persistence and seeded demo data
- a rule engine for coding, bank-rule, contact-default, and allocation-template suggestions
- a responsive frontend dashboard for review, approval, overrides, imports, and audit logs
- automated tests using the Python standard library

## Repository Layout

```text
Accounting/
├── .github/                 GitHub Actions workflow and templates
├── app/                     Backend, domain logic, and static frontend
├── docs/                    GitHub and deployment documentation
├── tests/                   Automated test suite
├── Dockerfile               Container build
├── run.py                   App entrypoint
├── start-app.bat            Windows launcher
└── start-app.ps1            PowerShell launcher
```

## Features

- Analyse imported bank-feed transactions against prior coding history
- Suggest bank rules, contact defaults, allocation templates, and best-match coding
- Auto-apply high-confidence coding suggestions when enabled
- Manual override workflow for human-in-the-loop review
- Exportable audit trail and configurable confidence thresholds
- Docker-ready deployment with no third-party Python dependencies

## Quick Start

```powershell
$env:APP_DB_PATH="E:\Autoworkshop\Accounting\data\accounting.db"
& "C:\Users\HP\.cache\codex-runtimes\codex-primary-runtime\dependencies\python\python.exe" run.py
```

Open [http://localhost:8000](http://localhost:8000).

## Tests

```powershell
& "C:\Users\HP\.cache\codex-runtimes\codex-primary-runtime\dependencies\python\python.exe" -m unittest discover -s tests -v
```

## GitHub Ready

This folder is prepared to become its own GitHub repository. It includes:

- GitHub Actions CI in `.github/workflows/ci.yml`
- issue templates for bugs and features
- a pull request template
- a contributor guide
- deployment and architecture notes
- a permissive MIT license
- a static GitHub Pages demo under `docs/`

If you publish this folder as a standalone repository, keep `.github/`, `docs/`, `Dockerfile`, and `README.md` at the repository root exactly as they are now.

## GitHub Pages Demo

The repository now includes a static browser-only demo that works on GitHub Pages:

- entry page: `docs/index.html`
- styles: `docs/pages-demo.css`
- client-side logic: `docs/pages-demo.js`

To publish it on GitHub Pages:

1. Push the repository to GitHub.
2. Open repository `Settings`.
3. Open `Pages`.
4. Set `Source` to `Deploy from a branch`.
5. Select branch `main`.
6. Select folder `/docs`.
7. Save.

GitHub will publish the demo site from the `docs/` folder. This demo is intentionally static and does not run the Python backend.

## Deployment

The application is ready to deploy as a container:

```powershell
docker build -t accounting-automation .
docker run -p 8000:8000 accounting-automation
```

The app stores data in `APP_DB_PATH` and defaults to `/app/data/accounting.db` in Docker.

## Important Scope Note

The current app implements the full review, decisioning, persistence, and audit workflow. Live Xero and MYOB UI automation is still adapter-ready rather than integrated, because that part needs real browser selectors, credentials handling, and environment-specific automation logic.

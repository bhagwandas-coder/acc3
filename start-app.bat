@echo off
setlocal
cd /d "%~dp0"
if not exist data mkdir data
set APP_DB_PATH=%~dp0data\accounting.db
set APP_HOST=127.0.0.1
set APP_PORT=8000
"C:\Users\HP\.cache\codex-runtimes\codex-primary-runtime\dependencies\python\python.exe" run.py
if errorlevel 1 (
  echo.
  echo The app stopped because of an error.
)
pause

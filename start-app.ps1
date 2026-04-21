$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot
if (-not (Test-Path "$PSScriptRoot\data")) {
    New-Item -ItemType Directory -Path "$PSScriptRoot\data" | Out-Null
}
$env:APP_DB_PATH = "$PSScriptRoot\data\accounting.db"
$env:APP_HOST = "127.0.0.1"
$env:APP_PORT = "8000"
& "C:\Users\HP\.cache\codex-runtimes\codex-primary-runtime\dependencies\python\python.exe" "$PSScriptRoot\run.py"

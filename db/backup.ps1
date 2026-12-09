# =====================================================================
# db/backup.ps1                         Task: S3-DBA-06 (part 2: backup)
# Saves the whole "public" schema (tables, triggers, views, functions AND data)
# into one .sql file in db/backups/.
# RUN (from the project root, in the VS Code terminal):
#   powershell -ExecutionPolicy Bypass -File db/backup.ps1
# Needs the PostgreSQL command-line tools (pg_dump). Reads DATABASE_URL from db/.env.
# Backups contain salaries and birth dates (personal data): db/backups/ must be
# in .gitignore and a backup file must NEVER be committed.
# =====================================================================
$ErrorActionPreference = 'Stop'
$here = $PSScriptRoot    # the db folder

function Find-PgTool([string]$name) {
    $cmd = Get-Command $name -ErrorAction SilentlyContinue
    if ($cmd) { return $cmd.Source }
    $found = Get-ChildItem "C:\Program Files\PostgreSQL\*\bin\$name.exe" -ErrorAction SilentlyContinue |
             Sort-Object FullName -Descending | Select-Object -First 1
    if ($found) { return $found.FullName }
    throw "$name not found. Install the PostgreSQL command-line tools first (see GUIDE)."
}
$pgdump = Find-PgTool 'pg_dump'

$envFile = Join-Path $here '.env'
if (-not (Test-Path $envFile)) { $envFile = Join-Path (Split-Path $here) '.env' }
if (-not (Test-Path $envFile)) { throw '.env was not found (looked in db/ and the project root).' }

$line = Get-Content $envFile | Where-Object { $_ -match '^\s*DATABASE_URL\s*=' } | Select-Object -First 1
if (-not $line) { throw 'DATABASE_URL was not found in .env' }
$url = ($line -replace '^\s*DATABASE_URL\s*=\s*', '').Trim().Trim('"').Trim("'")

$dir = Join-Path $here 'backups'
New-Item -ItemType Directory -Force -Path $dir | Out-Null
$file = Join-Path $dir ('hope_{0}.sql' -f (Get-Date -Format 'yyyyMMdd_HHmm'))

& $pgdump --dbname="$url" --schema=public --no-owner --no-privileges --file="$file"
if ($LASTEXITCODE -ne 0) { throw 'pg_dump failed - read the message above.' }

$kb = [math]::Round((Get-Item $file).Length / 1KB)
Write-Host "Backup saved: $file ($kb KB)" -ForegroundColor Green

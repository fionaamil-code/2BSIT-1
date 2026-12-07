# =====================================================================
# db/restore.ps1                        Task: S3-DBA-06 (part 2: restore)
# Loads a backup made by backup.ps1 into an EMPTY database.
# SAFETY: you pass the target URL yourself (the script never reads .env), and it
# refuses to run if the target already has tables in "public".
# Practise on a throw-away second Supabase project, NEVER on your main one.
# RUN (from the project root):
#   powershell -ExecutionPolicy Bypass -File db/restore.ps1 -BackupFile db/backups/hope_YYYYMMDD_HHMM.sql -TargetUrl "postgresql://..."
# =====================================================================
param(
    [Parameter(Mandatory = $true)][string]$BackupFile,
    [Parameter(Mandatory = $true)][string]$TargetUrl
)
$ErrorActionPreference = 'Stop'

function Find-PgTool([string]$name) {
    $cmd = Get-Command $name -ErrorAction SilentlyContinue
    if ($cmd) { return $cmd.Source }
    $found = Get-ChildItem "C:\Program Files\PostgreSQL\*\bin\$name.exe" -ErrorAction SilentlyContinue |
             Sort-Object FullName -Descending | Select-Object -First 1
    if ($found) { return $found.FullName }
    throw "$name not found. Install the PostgreSQL command-line tools first (see GUIDE)."
}
$psql = Find-PgTool 'psql'

if (-not (Test-Path $BackupFile)) { throw "Backup file not found: $BackupFile" }

$existing = & $psql --dbname="$TargetUrl" -t -A -c "SELECT count(*) FROM information_schema.tables WHERE table_schema = 'public'"
if ($LASTEXITCODE -ne 0) { throw 'Could not connect to the target database. Check -TargetUrl.' }
if ([int]$existing -gt 0) { throw "Target already has $existing table(s) in public. Restore only into an EMPTY database. Nothing was changed." }

# The indexes in the backup use pg_trgm from the "extensions" schema (Supabase default).
& $psql --dbname="$TargetUrl" -v ON_ERROR_STOP=1 -c "CREATE EXTENSION IF NOT EXISTS pg_trgm WITH SCHEMA extensions"
if ($LASTEXITCODE -ne 0) { throw 'Could not create the pg_trgm extension.' }

# pg_dump 17 writes "CREATE SCHEMA public;" but Supabase already has that schema: remove it
# (and the schema comment) from a temporary copy, then load the copy.
$lines = [System.IO.File]::ReadAllLines((Resolve-Path $BackupFile).Path)
$keep  = $lines | Where-Object { $_ -notmatch '^CREATE SCHEMA public;' -and $_ -notmatch '^COMMENT ON SCHEMA public' }
$clean = Join-Path $env:TEMP 'hope_restore_clean.sql'
[System.IO.File]::WriteAllLines($clean, $keep, (New-Object System.Text.UTF8Encoding $false))
& $psql --dbname="$TargetUrl" -v ON_ERROR_STOP=1 --single-transaction --file="$clean"
$exit = $LASTEXITCODE
Remove-Item $clean -ErrorAction SilentlyContinue
if ($exit -ne 0) { throw 'Restore failed - nothing was kept (it ran in one transaction).' }

Write-Host 'Restore finished. Now compare row counts (db/tests/S3-DBA-06_row_counts.sql).' -ForegroundColor Green

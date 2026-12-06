<#
.SYNOPSIS
  Read-only summary of a project directory and its Git/package metadata.

.DESCRIPTION
  Does not edit, delete, install, commit, push, or deploy anything.
  Run from the project directory or pass -Path.
#>
[CmdletBinding()]
param(
    [Parameter()]
    [string]$Path = (Get-Location).Path
)

$ErrorActionPreference = "Continue"

if (-not (Test-Path -LiteralPath $Path -PathType Container)) {
    Write-Error "Directory not found: $Path"
    exit 1
}

$resolved = (Resolve-Path -LiteralPath $Path).Path
Write-Host "`nPROJECT STATUS (READ-ONLY)" -ForegroundColor Cyan
Write-Host "Path: $resolved"

$git = Get-Command git -ErrorAction SilentlyContinue
if ($git) {
    $inside = & git -C $resolved rev-parse --is-inside-work-tree 2>$null
    if ($LASTEXITCODE -eq 0 -and $inside -eq "true") {
        Write-Host "`nGit branch:" -ForegroundColor Yellow
        & git -C $resolved branch --show-current
        Write-Host "`nGit status:" -ForegroundColor Yellow
        & git -C $resolved status --short --branch
        Write-Host "`nRecent commit:" -ForegroundColor Yellow
        & git -C $resolved log -1 --oneline
    } else {
        Write-Host "`nNo Git repository detected at this path."
    }
} else {
    Write-Host "`nGit command not found; Git checks skipped."
}

$packagePath = Join-Path $resolved "package.json"
if (Test-Path -LiteralPath $packagePath -PathType Leaf) {
    try {
        $package = Get-Content -LiteralPath $packagePath -Raw | ConvertFrom-Json
        Write-Host "`nNode project:" -ForegroundColor Yellow
        Write-Host "Name: $($package.name)"
        Write-Host "Version: $($package.version)"
        if ($package.scripts) {
            Write-Host "Scripts:"
            $package.scripts.PSObject.Properties | ForEach-Object {
                Write-Host ("  {0}: {1}" -f $_.Name, $_.Value)
            }
        }
    } catch {
        Write-Warning "package.json exists but could not be parsed: $($_.Exception.Message)"
    }
} else {
    Write-Host "`nNo package.json found at project root."
}

Write-Host "`nRead-only inspection complete. No files were changed." -ForegroundColor Green

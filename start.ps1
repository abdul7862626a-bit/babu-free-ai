# Babu Free AI - start the program (Windows PowerShell)
# Locked to this computer only: 127.0.0.1, port 3001.
$ErrorActionPreference = "Stop"

Set-Location (Join-Path $PSScriptRoot "freellmapi")

if (-not (Test-Path "server\dist\index.js")) {
    Write-Host "Not set up yet. Run .\setup.ps1 first."
    exit 1
}

Write-Host "Starting Babu Free AI ..."
Write-Host "Dashboard: http://127.0.0.1:3001"
Write-Host "Keep this window open. Press Ctrl+C to stop."
$env:HOST = "127.0.0.1"
$env:PORT = "3001"
node server/dist/index.js

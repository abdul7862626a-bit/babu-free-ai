# Babu Free AI - one-time setup (Windows PowerShell)
# Downloads FreeLLMAPI (open source, MIT) into .\freellmapi, installs it,
# creates a private .env, and builds it. Safe to run again.
$ErrorActionPreference = "Stop"

Set-Location $PSScriptRoot

Write-Host "== Babu Free AI setup =="

# 1. Check Node.js (>= 20.18 and < 25) and git
if (-not (Get-Command node -ErrorAction SilentlyContinue)) {
    Write-Host "ERROR: Node.js is not installed. Get the free LTS version from https://nodejs.org and run this again."
    exit 1
}
$nodeVersion = (node --version).TrimStart("v")
$parts = $nodeVersion.Split(".")
$major = [int]$parts[0]
$minor = [int]$parts[1]
if ($major -lt 20 -or ($major -eq 20 -and $minor -lt 18) -or $major -ge 25) {
    Write-Host "ERROR: Node.js v$nodeVersion found, but version 20.18 to 24 is needed."
    Write-Host "Get the free LTS version from https://nodejs.org and run this again."
    exit 1
}
Write-Host "Node.js v$nodeVersion - OK"

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Host "ERROR: Git is not installed. Get it free from https://git-scm.com and run this again."
    exit 1
}

# 2. Download FreeLLMAPI if missing
if (Test-Path "freellmapi\.git") {
    Write-Host "FreeLLMAPI already downloaded - keeping it."
} else {
    Write-Host "Downloading FreeLLMAPI from github.com/tashfeenahmed/freellmapi ..."
    git clone --depth 1 https://github.com/tashfeenahmed/freellmapi.git freellmapi
    if ($LASTEXITCODE -ne 0) { Write-Host "ERROR: download failed. Check your internet and run this again."; exit 1 }
}

Set-Location freellmapi

# 3. Create .env with a generated secret key if missing (key is never printed)
if (Test-Path ".env") {
    Write-Host ".env already exists - keeping your settings."
} else {
    Write-Host "Creating private .env with a new secret key ..."
    $key = node -e "console.log(require('crypto').randomBytes(32).toString('hex'))"
    @"
ENCRYPTION_KEY=$key
HOST=127.0.0.1
PORT=3001
"@ | Set-Content -Path ".env" -Encoding ascii
    $key = $null
    Write-Host ".env created (secret key inside - never share this file)."
}

# 4. Install and build
Write-Host "Installing packages (this can take a few minutes) ..."
npm install
if ($LASTEXITCODE -ne 0) { Write-Host "ERROR: npm install failed. Run this script again to retry."; exit 1 }
Write-Host "Building ..."
npm run build
if ($LASTEXITCODE -ne 0) { Write-Host "ERROR: build failed. Run this script again to retry."; exit 1 }

Set-Location $PSScriptRoot
Write-Host ""
Write-Host "== Setup done! =="
Write-Host "Start it with:   .\start.ps1"
Write-Host "Then open the dashboard in your browser:  http://127.0.0.1:3001"
Write-Host "Next steps (create account, add your free keys, connect Claude Code)"
Write-Host "are in README.md, Steps 3 and 4."

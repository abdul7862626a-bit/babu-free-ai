# Babu Free AI — install all skills direct into Claude Code.
# Copies skills\*.md to %USERPROFILE%\.claude\skills\<name>\SKILL.md
# Safe to run again. No downloads.
$ErrorActionPreference = "Stop"

Set-Location $PSScriptRoot

if (-not (Test-Path "skills")) {
    Write-Host "ERROR: skills folder not found. Run this from inside the babu-free-ai folder."
    exit 1
}

$ClaudeSkillsDir = Join-Path $env:USERPROFILE ".claude\skills"
New-Item -ItemType Directory -Force -Path $ClaudeSkillsDir | Out-Null

$count = 0
foreach ($f in Get-ChildItem -Path "skills" -Filter "*.md") {
    $name = $f.BaseName
    $dest = Join-Path $ClaudeSkillsDir $name
    New-Item -ItemType Directory -Force -Path $dest | Out-Null
    Copy-Item -Path $f.FullName -Destination (Join-Path $dest "SKILL.md") -Force
    Write-Host "Installed skill: $name"
    $count++
}

if ($count -eq 0) {
    Write-Host "ERROR: no skill files found in skills\"
    exit 1
}

Write-Host ""
Write-Host "Done! $count skills are now inside Claude Code (listed above)."
Write-Host ""
Write-Host "Restart Claude Code so it sees the new skills."
Write-Host ""
Write-Host "------------------------------------------------------------"
Write-Host "Connect Claude Code to your free-token router (Step 4):"
Write-Host "First start the router in another terminal:  .\start.ps1"
Write-Host "Then run:"
Write-Host ""
Write-Host '  $env:ANTHROPIC_BASE_URL = "http://localhost:3001"'
Write-Host '  $env:ANTHROPIC_AUTH_TOKEN = "<your unified key from the dashboard>"'
Write-Host '  $env:CLAUDE_CODE_AUTO_MODE_SERVER = "0"'
Write-Host "  claude"
Write-Host ""
Write-Host "Your unified key is on the Keys page at http://127.0.0.1:3001"
Write-Host "Honest note: free tokens come from your own free keys, inside each"
Write-Host "company's free limits. That is a lot of free help - but not unlimited."
Write-Host "------------------------------------------------------------"

<#
.SYNOPSIS
    Installs the Anti-Slop Pre-Commit Hook into any Git repository.
.DESCRIPTION
    Configures .git/hooks/pre-commit to automatically execute slop_detector.ps1
    before any commit. Blocks commits containing high-severity AI slop tells.
.PARAMETER RepoPath
    Path to target repository. Defaults to current directory.
#>

param(
    [string]$RepoPath = "."
)

$gitDir = Join-Path $RepoPath ".git"
if (-not (Test-Path $gitDir)) {
    Write-Error "No .git directory found at '$RepoPath'. Initialize git first."
    exit 1
}

$hooksDir = Join-Path $gitDir "hooks"
if (-not (Test-Path $hooksDir)) {
    New-Item -ItemType Directory -Path $hooksDir -Force | Out-Null
}

$hookFile = Join-Path $hooksDir "pre-commit"

$hookContent = @'
#!/bin/sh
# Anti-Slop Pre-Commit Gating Hook
echo "Running Anti-Slop Craft Detector pre-commit audit..."

# Try PowerShell Core, then Windows PowerShell
if command -v pwsh >/dev/null 2>&1; then
    pwsh -ExecutionPolicy Bypass -Command "powershell -ExecutionPolicy Bypass -File \"$HOME/.gemini/config/skills/anti-slop-design/scripts/slop_detector.ps1\" -Target . -Severity high"
elif command -v powershell >/dev/null 2>&1; then
    powershell -ExecutionPolicy Bypass -Command "powershell -ExecutionPolicy Bypass -File \"$HOME/.gemini/config/skills/anti-slop-design/scripts/slop_detector.ps1\" -Target . -Severity high"
elif [ -f "$HOME/.gemini/config/skills/anti-slop-design/scripts/slop_detector.sh" ]; then
    bash "$HOME/.gemini/config/skills/anti-slop-design/scripts/slop_detector.sh" . high
else
    echo "Warning: Anti-slop scanner not found in PATH, skipping hook."
    exit 0
fi

EXIT_CODE=$?
if [ $EXIT_CODE -ne 0 ]; then
    echo "Commit BLOCKED: Resolve high-severity AI slop tells or run with -Fix."
    exit 1
fi
exit 0
'@

Set-Content -Path $hookFile -Value $hookContent -Encoding utf8
Write-Host "[OK] Anti-Slop pre-commit hook installed successfully into: $hookFile" -ForegroundColor Green

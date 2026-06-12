# Claude Scaffold installer (Windows PowerShell)
# Usage: .\install.ps1 -Target C:\path\to\project
param([Parameter(Mandatory=$true)][string]$Target)

$ErrorActionPreference = "Stop"
if (-not (Test-Path $Target)) { Write-Error "Target does not exist: $Target" }

$Src = Join-Path $PSScriptRoot "template"
if (-not (Test-Path $Src)) { Write-Error "Run from a cloned repo (template/ not found)." }

$DestClaude = Join-Path $Target ".claude"
$MemDir = Join-Path $DestClaude "memory"
New-Item -ItemType Directory -Force -Path $DestClaude | Out-Null

if (Test-Path $MemDir) {
  Write-Host "⚠ Existing memory bank found — preserving it."
  Get-ChildItem (Join-Path $Src ".claude") | Where-Object { $_.Name -ne "memory" } |
    Copy-Item -Destination $DestClaude -Recurse -Force
} else {
  Copy-Item (Join-Path $Src ".claude\*") $DestClaude -Recurse -Force
}

$ClaudeMd = Join-Path $Target "CLAUDE.md"
if (Test-Path $ClaudeMd) { Write-Host "⚠ CLAUDE.md exists — left untouched." }
else { Copy-Item (Join-Path $Src "CLAUDE.md") $ClaudeMd }
Copy-Item (Join-Path $Src "CLAUDE.local.md.example") $Target -ErrorAction SilentlyContinue

$GitIgnore = Join-Path $Target ".gitignore"
if (-not (Test-Path $GitIgnore) -or -not (Select-String -Path $GitIgnore -Pattern "CLAUDE.local.md" -Quiet)) {
  Add-Content $GitIgnore "`n# Claude Scaffold — personal files`nCLAUDE.local.md"
}

Write-Host "✅ Installed into $Target"
Write-Host "→ Next: cd $Target ; claude   then run: /onboard"

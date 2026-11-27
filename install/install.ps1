# install.ps1 -- copy every skill in this repo into the DSH global skills dir.
# Pure ASCII on purpose: VBScript/PowerShell quoting with CJK is fragile.
# Usage:
#   powershell -ExecutionPolicy Bypass -File install\install.ps1
#   powershell -ExecutionPolicy Bypass -File install\install.ps1 -WhatIf

param(
    [string]$Dest = (Join-Path $env:USERPROFILE ".dsh\skills"),
    [switch]$WhatIf,
    [switch]$Force
)

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
$skillsRoot = Join-Path $root "skills"

if (-not (Test-Path $skillsRoot)) {
    Write-Host "ERROR: skills dir not found: $skillsRoot"
    exit 1
}
if (-not (Test-Path $Dest)) {
    Write-Host "Creating dest: $Dest"
    if (-not $WhatIf) { New-Item -ItemType Directory -Path $Dest -Force | Out-Null }
}

# each skill = a directory that directly contains SKILL.md
$manifests = Get-ChildItem -Path $skillsRoot -Recurse -Filter "SKILL.md" -File
Write-Host ("Found {0} SKILL.md files" -f $manifests.Count)

$installed = 0
$skipped = 0

foreach ($m in $manifests) {
    $srcDir = $m.Directory
    $rel = $srcDir.FullName.Substring($skillsRoot.Length + 1)
    # skills\01-open\PenglongHuang-...  ->  novel-01-open-PenglongHuang-...
    $name = "novel-" + ($rel -replace "[\\/]", "-")
    $target = Join-Path $Dest $name

    if ((Test-Path $target) -and (-not $Force)) {
        Write-Host ("SKIP  exists: {0}" -f $name)
        $skipped++
        continue
    }
    Write-Host ("COPY  {0}" -f $name)
    if (-not $WhatIf) {
        if (Test-Path $target) { Remove-Item -Recurse -Force $target }
        Copy-Item -Recurse -Force $srcDir.FullName $target
    }
    $installed++
}

Write-Host ""
Write-Host ("Done. copied={0} skipped={1} dest={2}" -f $installed, $skipped, $Dest)
Write-Host "Restart DSH (or reload the profile) so it rescans the skills dir."

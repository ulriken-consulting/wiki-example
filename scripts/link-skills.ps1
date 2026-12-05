#Requires -Version 5.1
<#
.SYNOPSIS
    Links this wiki's .agents/skills folder into a product repo via a Windows junction, so Codex
    so Codex discovers the shared skills without copying files.

.DESCRIPTION
    Run this script FROM INSIDE the product repo that should gain access to the skills
    (e.g. my-frontend\). It creates a junction at <product-repo>\.agents\skills pointing at
    this wiki's .agents\skills folder, assuming the sibling-clone layout described in
    docs/workspace-setup.md:

        C:\dev\wiki-example\   (this wiki)
        C:\dev\my-frontend\       (product repo — run the script from here)

    Defaults to a dry run (-WhatIf-style preview); pass -Apply to actually create the junction.

.PARAMETER WikiPath
    Path to this wiki repo (the one containing .agents\skills). Defaults to '..\wiki-example'
    relative to the current directory — adjust if your wiki repo has a different name/location.

.PARAMETER Apply
    Actually create the junction. Without this switch, the script only reports what it would do.

.EXAMPLE
    # From inside C:\dev\my-frontend, preview what would happen:
    ..\wiki-example\scripts\link-skills.ps1

.EXAMPLE
    # Actually create the link:
    ..\wiki-example\scripts\link-skills.ps1 -Apply
#>
param(
    [string]$WikiPath = '..\wiki-example',
    [switch]$Apply
)

$ErrorActionPreference = 'Stop'

$resolvedWikiPath = Resolve-Path -Path $WikiPath -ErrorAction SilentlyContinue
if (-not $resolvedWikiPath) {
    Write-Error "Could not resolve wiki path '$WikiPath'. Run this from inside the product repo, and pass -WikiPath if your wiki repo isn't at the default relative location."
    exit 1
}

$sourceSkillsPath = Join-Path $resolvedWikiPath '.agents\skills'
if (-not (Test-Path $sourceSkillsPath)) {
    Write-Error "No .agents\skills folder found at '$sourceSkillsPath'. Check -WikiPath points at the wiki repo root."
    exit 1
}

$targetAgentsPath = Join-Path (Get-Location) '.agents'
$targetLinkPath = Join-Path $targetAgentsPath 'skills'

if (Test-Path $targetLinkPath) {
    $existingItem = Get-Item $targetLinkPath -Force
    if ($existingItem.LinkType -eq 'Junction') {
        Write-Output "A junction already exists at '$targetLinkPath' -> '$($existingItem.Target)'."
        Write-Output "Remove it first (Remove-Item '$targetLinkPath') if you want to re-point it."
    } else {
        Write-Error "'$targetLinkPath' already exists and is not a junction. Refusing to overwrite a real folder/file — move or remove it manually first."
    }
    exit 1
}

Write-Output "Source (this wiki's skills):   $sourceSkillsPath"
Write-Output "Target (new junction):         $targetLinkPath"

if (-not $Apply) {
    Write-Output ''
    Write-Output 'Dry run only — no changes made. Re-run with -Apply to create the junction.'
    exit 0
}

if (-not (Test-Path $targetAgentsPath)) {
    New-Item -ItemType Directory -Path $targetAgentsPath | Out-Null
}

New-Item -ItemType Junction -Path $targetLinkPath -Target $sourceSkillsPath | Out-Null
Write-Output "Created junction: $targetLinkPath -> $sourceSkillsPath"
Write-Output ''
Write-Output "Consider adding '.agents/skills' to this repo's .gitignore if you don't want the"
Write-Output 'junction itself tracked (each clone should run this script locally instead).'

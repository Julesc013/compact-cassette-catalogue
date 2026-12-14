[CmdletBinding()]
param()

Set-StrictMode -Version 2.0
$ErrorActionPreference = 'Stop'

$repositoryRoot = Split-Path -Parent $PSScriptRoot
$requiredFiles = @(
    'README.md',
    'CHANGELOG.md',
    'RELEASE_NOTES.md',
    'TODO.md',
    'docs/README.md',
    'docs/governance/1x-current.md',
    'RELEASE_VALIDATION_1.2.0.md',
    'docs/governance/1x-branch-recovery-2026-08-05.md',
    'docs/governance/legacy-maintenance.md',
    'docs/planning/1.3.0-recovery-plan.md',
    'docs/planning/1.3.0-salvage-ledger.md',
    'docs/planning/1.3.0-milestones.md',
    'docs/planning/1.3.0-alpha.1.md',
    'docs/planning/1.3.0-beta.1.md',
    'docs/planning/1.3.0-stable.md',
    'docs/testing/1.3.0-qualification-matrix.md',
    'docs/compatibility/1x-evidence-matrix.md',
    'release/validation/1.3.0-preparation-2026-08-05.md',
    'release/validation/1.3.0-reconstructed-baseline.md'
)

$failures = New-Object Collections.Generic.List[String]
foreach ($relativePath in $requiredFiles) {
    if (-not (Test-Path -LiteralPath (Join-Path $repositoryRoot $relativePath) -PathType Leaf)) {
        $failures.Add("Required maintenance document is missing: $relativePath")
    }
}

$trackedMarkdown = @(& git -C $repositoryRoot ls-files '*.md')
if ($LASTEXITCODE -ne 0) {
    throw 'Could not enumerate tracked Markdown files.'
}
foreach ($relativePath in $trackedMarkdown) {
    $fullPath = Join-Path $repositoryRoot $relativePath
    $content = Get-Content -LiteralPath $fullPath -Raw
    foreach ($match in [regex]::Matches($content, '\[[^\]]+\]\((?<target>[^\)]+)\)')) {
        $target = $match.Groups['target'].Value.Trim()
        if ($target.StartsWith('<') -and $target.EndsWith('>')) {
            $target = $target.Substring(1, $target.Length - 2)
        }
        $target = ($target -split '\s+"')[0]
        $target = ($target -split '#')[0]
        if ([string]::IsNullOrWhiteSpace($target) -or
                $target -match '^(?i:https?|mailto):' -or
                $target.StartsWith('#')) {
            continue
        }

        $decodedTarget = [Uri]::UnescapeDataString($target) -replace '/', '\'
        $resolvedTarget = [IO.Path]::GetFullPath((Join-Path (Split-Path -Parent $fullPath) $decodedTarget))
        if (-not (Test-Path -LiteralPath $resolvedTarget)) {
            $failures.Add("Broken local link in ${relativePath}: $target")
        }
    }
}

$todo = Get-Content -LiteralPath (Join-Path $repositoryRoot 'TODO.md') -Raw
foreach ($heading in @('## 1.2 stable', '## Release decisions and evidence', '## 1.3 Beta 1')) {
    if (-not $todo.Contains($heading)) {
        $failures.Add("Release board is missing a workstream: $heading")
    }
}

$policy = Get-Content -LiteralPath (Join-Path $repositoryRoot 'docs/governance/1x-current.md') -Raw
foreach ($identity in @('050b2287eed71e12b78136e5f87ec4fb0ef268cf', 'c4115b82ea43fdd763685d862a08fe5c61db6dff', 'legacy/1.x', 'dev/1.x', 'dev/2.x')) {
    if (-not $policy.Contains($identity)) {
        $failures.Add("Current branch policy is missing: $identity")
    }
}

$releaseNotes = Get-Content -LiteralPath (Join-Path $repositoryRoot 'RELEASE_NOTES.md') -Raw
foreach ($statement in @('1.2 Beta 1', 'prerelease', '1.1.2', 'Historical Alpha 1 notes')) {
    if (-not $releaseNotes.Contains($statement)) {
        $failures.Add("Release notes are missing a disclosure: $statement")
    }
}

# The live feed comes from the former master, not the branch-local 1.x label.
$feedBlob = (& git -C $repositoryRoot rev-parse 'HEAD:VERSION').Trim()
if ($LASTEXITCODE -ne 0 -or $feedBlob -cne 'd3fde9753ae0121baac108cf188881efb7eae061') {
    $failures.Add('The committed update feed differs from the published Beta 1 feed.')
}

$versionLines = @(Get-Content -LiteralPath (Join-Path $repositoryRoot 'VERSION'))
$expectedFeed = @('1.2.0', 'Beta 1', '14/05/2026')
if (($versionLines -join "`n") -cne ($expectedFeed -join "`n")) {
    $failures.Add('The public three-line VERSION feed changed before stable publication.')
}

& git -C $repositoryRoot diff --check
if ($LASTEXITCODE -ne 0) {
    $failures.Add('git diff --check reported whitespace errors.')
}

if ($failures.Count -gt 0) {
    throw "Documentation validation failed:`n - $($failures -join "`n - ")"
}

Write-Host "Legacy documentation verified: $($trackedMarkdown.Count) tracked Markdown files, required plans present, local links valid, public feed isolated."

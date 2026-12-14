<#
.SYNOPSIS
    Filter, approve/reject, and auto-publish local Jekyll devlog drafts to GitHub Pages.

.DESCRIPTION
    Scans <_drafts/*.md> in the aliwan-dev.github.io repository:
      - publish_status: "approved" -> validates front-matter, strips internal control fields,
        moves to <_posts/YYYY-MM-DD-slug.md>, commits ONLY the published post(s), and pushes to GitHub.
      - publish_status: "rejected" -> moves to <_drafts/archived/> so it is never published.
      - publish_status: "draft"    -> leaves untouched in <_drafts/>.

.EXAMPLE
    .\scripts\publish-approved-drafts.ps1 -ListOnly
    .\scripts\publish-approved-drafts.ps1 -DryRun
    .\scripts\publish-approved-drafts.ps1 -Approve "2026-12-14-my-post.md"
    .\scripts\publish-approved-drafts.ps1 -Approve "1","3" -Reject "2"
    .\scripts\publish-approved-drafts.ps1 -NoPush
#>
[CmdletBinding()]
param(
    [switch]$ListOnly,
    [string[]]$Approve,
    [string[]]$Reject,
    [switch]$DryRun,
    [switch]$NoPush
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

$RepoRoot    = Split-Path -Parent $PSScriptRoot
$DraftsDir   = Join-Path $RepoRoot "_drafts"
$ArchiveDir  = Join-Path $DraftsDir "archived"
$PostsDir    = Join-Path $RepoRoot "_posts"
$Utf8NoBom   = New-Object System.Text.UTF8Encoding($false)

function Read-Utf8Text {
    param([string]$Path)
    return [System.IO.File]::ReadAllText($Path, [System.Text.Encoding]::UTF8)
}

function Write-Utf8NoBom {
    param([string]$Path, [string]$Text)
    [System.IO.File]::WriteAllText($Path, $Text, $Utf8NoBom)
}

function Get-YamlScalar {
    param([string]$FrontMatter, [string]$Key)
    $pattern = "(?m)^$([regex]::Escape($Key))\s*:\s*(.*)$"
    $m = [regex]::Match($FrontMatter, $pattern)
    if (-not $m.Success) { return "" }
    $val = $m.Groups[1].Value.Trim()
    # Strip inline YAML comment if unquoted
    if ($val -match '^"([^"]*)"') {
        return $Matches[1].Trim()
    }
    if ($val -match "^'([^']*)'") {
        return $Matches[1].Trim()
    }
    $val = ($val -replace '\s+#.*$', '').Trim()
    return $val
}

function Parse-DraftFile {
    param([System.IO.FileInfo]$File)
    $raw = Read-Utf8Text -Path $File.FullName
    $m = [regex]::Match($raw, '(?s)^---\r?\n(.*?)\r?\n---\r?\n?(.*)$')
    if (-not $m.Success) {
        return [PSCustomObject]@{
            File          = $File
            Valid         = $false
            Error         = "Missing or malformed YAML front-matter"
            FrontMatter   = ""
            Body          = $raw
            Title         = $File.BaseName
            Date          = ""
            AppSlug       = ""
            PostType      = ""
            Summary       = ""
            Layout        = ""
            PublishStatus = "draft"
            SourceRepo    = ""
        }
    }

    $fm   = $m.Groups[1].Value
    $body = $m.Groups[2].Value
    $status = (Get-YamlScalar -FrontMatter $fm -Key "publish_status").ToLowerInvariant()
    if ([string]::IsNullOrWhiteSpace($status)) { $status = "draft" }

    return [PSCustomObject]@{
        File          = $File
        Valid         = $true
        Error         = ""
        FrontMatter   = $fm
        Body          = $body
        Title         = Get-YamlScalar -FrontMatter $fm -Key "title"
        Date          = Get-YamlScalar -FrontMatter $fm -Key "date"
        AppSlug       = Get-YamlScalar -FrontMatter $fm -Key "app_slug"
        PostType      = Get-YamlScalar -FrontMatter $fm -Key "post_type"
        Summary       = Get-YamlScalar -FrontMatter $fm -Key "summary"
        Layout        = Get-YamlScalar -FrontMatter $fm -Key "layout"
        PublishStatus = $status
        SourceRepo    = Get-YamlScalar -FrontMatter $fm -Key "source_repo"
    }
}

function Set-DraftStatus {
    param([string]$FilePath, [string]$NewStatus)
    $raw = Read-Utf8Text -Path $FilePath
    $m = [regex]::Match($raw, '(?s)^(---\r?\n)(.*?)(\r?\n---\r?\n?.*)$')
    if (-not $m.Success) {
        throw "Cannot update publish_status in $FilePath : missing YAML front-matter."
    }
    $open  = $m.Groups[1].Value
    $fm    = $m.Groups[2].Value
    $close = $m.Groups[3].Value

    if ($fm -match '(?m)^publish_status\s*:') {
        $fm = [regex]::Replace($fm, '(?m)^publish_status\s*:.*$', "publish_status: `"$NewStatus`"")
    } else {
        $fm = $fm.TrimEnd("`r", "`n") + "`npublish_status: `"$NewStatus`""
    }
    Write-Utf8NoBom -Path $FilePath -Text ($open + $fm + $close)
}

function Strip-InternalFrontMatter {
    param([string]$FrontMatter)
    $lines = $FrontMatter -split '\r?\n'
    $kept = New-Object System.Collections.Generic.List[string]
    foreach ($line in $lines) {
        if ($line -match '^\s*#\s*---\s*Internal Publishing Control') { continue }
        if ($line -match '^\s*(publish_status|source_repo|source_commit)\s*:') { continue }
        $kept.Add($line)
    }
    return ($kept -join "`n").TrimEnd("`r", "`n")
}

function Build-PostFileName {
    param([string]$DraftFileName, [string]$DateStr)
    $slug = $DraftFileName
    if ($slug -match '^\d{4}-\d{2}-\d{2}-(.+)$') {
        $slug = $Matches[1]
    }
    return "$DateStr-$slug"
}

function Resolve-TargetDrafts {
    param(
        [array]$DraftObjects,
        [string[]]$Selectors
    )
    $matched = New-Object System.Collections.Generic.List[object]
    foreach ($sel in $Selectors) {
        $s = $sel.Trim()
        if ([string]::IsNullOrWhiteSpace($s)) { continue }

        # Match 1-based index
        $idx = 0
        if ([int]::TryParse($s, [ref]$idx) -and $idx -ge 1 -and $idx -le $DraftObjects.Count) {
            $matched.Add($DraftObjects[$idx - 1])
            continue
        }

        # Match exact or partial filename
        $found = @($DraftObjects | Where-Object {
            $_.File.Name -ieq $s -or $_.File.BaseName -ieq $s -or $_.File.Name -like "*$s*"
        })
        if ($found.Count -eq 0) {
            Write-Warning "No draft matched selector: '$s'"
        } else {
            foreach ($f in $found) { $matched.Add($f) }
        }
    }
    return @($matched | Select-Object -Unique)
}

# Ensure directories exist
if (-not (Test-Path $DraftsDir))  { New-Item -ItemType Directory -Force -Path $DraftsDir  | Out-Null }
if (-not (Test-Path $ArchiveDir)) { New-Item -ItemType Directory -Force -Path $ArchiveDir | Out-Null }
if (-not (Test-Path $PostsDir))   { New-Item -ItemType Directory -Force -Path $PostsDir   | Out-Null }

$draftFiles = @(Get-ChildItem -Path $DraftsDir -Filter "*.md" -File | Sort-Object Name)

if ($draftFiles.Count -eq 0) {
    Write-Host "[devlog-publisher] No drafts found in _drafts/." -ForegroundColor DarkGray
    exit 0
}

$drafts = @($draftFiles | ForEach-Object { Parse-DraftFile -File $_ })

# Handle -ListOnly
if ($ListOnly) {
    Write-Host "`n=== Local Devlog Drafts (_drafts/) ===" -ForegroundColor Cyan
    $i = 1
    foreach ($d in $drafts) {
        $color = switch ($d.PublishStatus) {
            "approved" { "Green" }
            "rejected" { "Red" }
            default    { "Yellow" }
        }
        $dateLabel = if ($d.Date) { $d.Date } else { "no-date" }
        $appLabel  = if ($d.AppSlug) { $d.AppSlug } else { "general" }
        Write-Host ("[{0}] [{1}] {2} | {3} | {4}" -f $i, $d.PublishStatus.ToUpper(), $dateLabel, $appLabel, $d.Title) -ForegroundColor $color
        Write-Host ("    File: {0}" -f $d.File.Name) -ForegroundColor DarkGray
        $i++
    }
    Write-Host ""
    exit 0
}

# Apply -Approve and -Reject status updates first
if ($Approve -and $Approve.Count -gt 0) {
    $toApprove = Resolve-TargetDrafts -DraftObjects $drafts -Selectors $Approve
    foreach ($d in $toApprove) {
        if ($DryRun) {
            Write-Host "[DRY-RUN] Would mark APPROVED: $($d.File.Name)" -ForegroundColor Green
            $d.PublishStatus = "approved"
        } else {
            Set-DraftStatus -FilePath $d.File.FullName -NewStatus "approved"
            Write-Host "[APPROVED] $($d.File.Name)" -ForegroundColor Green
            $d.PublishStatus = "approved"
        }
    }
}

if ($Reject -and $Reject.Count -gt 0) {
    $toReject = Resolve-TargetDrafts -DraftObjects $drafts -Selectors $Reject
    foreach ($d in $toReject) {
        if ($DryRun) {
            Write-Host "[DRY-RUN] Would mark REJECTED: $($d.File.Name)" -ForegroundColor Red
            $d.PublishStatus = "rejected"
        } else {
            Set-DraftStatus -FilePath $d.File.FullName -NewStatus "rejected"
            Write-Host "[REJECTED] $($d.File.Name)" -ForegroundColor Red
            $d.PublishStatus = "rejected"
        }
    }
}

# Re-parse if files were modified
if ((-not $DryRun) -and (($Approve -and $Approve.Count -gt 0) -or ($Reject -and $Reject.Count -gt 0))) {
    $drafts = @($draftFiles | ForEach-Object { Parse-DraftFile -File $_ })
}

$publishedRelPaths = New-Object System.Collections.Generic.List[string]
$publishedTitles   = New-Object System.Collections.Generic.List[string]
$archivedCount     = 0
$pendingCount      = 0

foreach ($d in $drafts) {
    if ($d.PublishStatus -eq "rejected") {
        $destArchive = Join-Path $ArchiveDir $d.File.Name
        if ($DryRun) {
            Write-Host "[DRY-RUN] Archive rejected draft: $($d.File.Name) -> _drafts/archived/$($d.File.Name)" -ForegroundColor DarkYellow
        } else {
            Move-Item -Path $d.File.FullName -Destination $destArchive -Force
            Write-Host "[ARCHIVED] $($d.File.Name) -> _drafts/archived/" -ForegroundColor DarkYellow
        }
        $archivedCount++
        continue
    }

    if ($d.PublishStatus -ne "approved") {
        $pendingCount++
        continue
    }

    # Validate approved draft
    if (-not $d.Valid) {
        Write-Warning "Skipping '$($d.File.Name)': $($d.Error)"
        continue
    }

    $missing = @()
    if ([string]::IsNullOrWhiteSpace($d.Layout))  { $missing += "layout" }
    if ([string]::IsNullOrWhiteSpace($d.Title))   { $missing += "title" }
    if ([string]::IsNullOrWhiteSpace($d.Date) -or ($d.Date -notmatch '^\d{4}-\d{2}-\d{2}$')) { $missing += "date (YYYY-MM-DD)" }
    if ([string]::IsNullOrWhiteSpace($d.Summary)) { $missing += "summary" }

    if ($missing.Count -gt 0) {
        Write-Warning "Skipping '$($d.File.Name)': missing/invalid required front-matter field(s): $($missing -join ', ')"
        continue
    }

    $postFileName = Build-PostFileName -DraftFileName $d.File.Name -DateStr $d.Date
    $destPostPath = Join-Path $PostsDir $postFileName
    $relPostPath  = "_posts/$postFileName"

    $cleanFm      = Strip-InternalFrontMatter -FrontMatter $d.FrontMatter
    $finalContent = "---`n$cleanFm`n---`n$($d.Body)"

    if ($DryRun) {
        Write-Host "[DRY-RUN] Publish: $($d.File.Name) -> $relPostPath" -ForegroundColor Green
        Write-Host "          Title : $($d.Title)" -ForegroundColor DarkGray
    } else {
        Write-Utf8NoBom -Path $destPostPath -Text $finalContent
        Remove-Item -Path $d.File.FullName -Force
        Write-Host "[PUBLISHED] $relPostPath ($($d.Title))" -ForegroundColor Green
    }

    $publishedRelPaths.Add($relPostPath)
    $publishedTitles.Add($d.Title)
}

Write-Host "`nSummary: $($publishedRelPaths.Count) approved, $archivedCount archived, $pendingCount pending in _drafts/." -ForegroundColor Cyan

if ($publishedRelPaths.Count -eq 0) {
    exit 0
}

if ($DryRun) {
    Write-Host "[DRY-RUN] Would git add, commit, and $(if ($NoPush) { 'skip push (-NoPush)' } else { 'push to origin' })." -ForegroundColor Cyan
    exit 0
}

# Git add (ONLY the newly published _posts/ files), commit, and push
Push-Location $RepoRoot
try {
    foreach ($rel in $publishedRelPaths) {
        & git add -- $rel
        if ($LASTEXITCODE -ne 0) {
            throw "git add failed for $rel"
        }
    }

    if ($publishedTitles.Count -eq 1) {
        $commitMsg = "devlog: publish $($publishedTitles[0])"
    } else {
        $commitMsg = "devlog: publish $($publishedTitles.Count) approved posts"
    }

    & git commit -m $commitMsg
    if ($LASTEXITCODE -ne 0) {
        throw "git commit failed."
    }
    Write-Host "[GIT] Committed: $commitMsg" -ForegroundColor Green

    if (-not $NoPush) {
        & git push
        if ($LASTEXITCODE -ne 0) {
            Write-Warning "[GIT] Commit succeeded locally, but 'git push' failed. Check network/auth and run 'git push' manually."
            exit 1
        }
        Write-Host "[GIT] Pushed to GitHub Pages successfully!" -ForegroundColor Green
    } else {
        Write-Host "[GIT] Skipped git push (-NoPush)." -ForegroundColor Yellow
    }
}
finally {
    Pop-Location
}

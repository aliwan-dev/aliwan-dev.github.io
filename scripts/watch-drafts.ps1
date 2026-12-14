<#
.SYNOPSIS
    Watches _drafts/*.md and automatically publishes approved drafts to GitHub Pages.

.DESCRIPTION
    Starts a lightweight local FileSystemWatcher on _drafts/. Whenever you edit a draft,
    change `publish_status: "approved"` (or `"rejected"`), and save the file, this watcher
    automatically invokes scripts/publish-approved-drafts.ps1.
    Press Ctrl+C to stop.

.EXAMPLE
    .\scripts\watch-drafts.ps1
    .\scripts\watch-drafts.ps1 -NoPush
    .\scripts\watch-drafts.ps1 -DryRun
#>
[CmdletBinding()]
param(
    [switch]$DryRun,
    [switch]$NoPush,
    [int]$DebounceMs = 1500
)

$RepoRoot        = Split-Path -Parent $PSScriptRoot
$DraftsDir       = Join-Path $RepoRoot "_drafts"
$PublisherScript = Join-Path $PSScriptRoot "publish-approved-drafts.ps1"

if (-not (Test-Path $DraftsDir)) {
    New-Item -ItemType Directory -Force -Path $DraftsDir | Out-Null
}

function Invoke-Publisher {
    $params = @{}
    if ($DryRun) { $params["DryRun"] = $true }
    if ($NoPush) { $params["NoPush"] = $true }
    try {
        & $PublisherScript @params
    }
    catch {
        Write-Warning "[watch-drafts] Publisher error: $_"
    }
}

Write-Host "=== Devlog Draft Watcher ===" -ForegroundColor Cyan
Write-Host "Watching : $DraftsDir" -ForegroundColor DarkGray
Write-Host "Mode     : $(if ($DryRun) { 'DRY-RUN' } elseif ($NoPush) { 'COMMIT ONLY (-NoPush)' } else { 'AUTO-COMMIT + AUTO-PUSH' })" -ForegroundColor DarkGray
Write-Host "Press Ctrl+C to stop.`n" -ForegroundColor DarkGray

# Initial scan on startup
Invoke-Publisher

$watcher = New-Object System.IO.FileSystemWatcher
$watcher.Path = $DraftsDir
$watcher.Filter = "*.md"
$watcher.IncludeSubdirectories = $false
$watcher.NotifyFilter = [System.IO.NotifyFilters]::LastWrite -bor [System.IO.NotifyFilters]::FileName -bor [System.IO.NotifyFilters]::CreationTime
$watcher.EnableRaisingEvents = $true

$script:PendingTrigger = $false
$script:LastEventTime  = [DateTime]::MinValue

$action = {
    $script:PendingTrigger = $true
    $script:LastEventTime  = Get-Date
}

$subs = @(
    Register-ObjectEvent -InputObject $watcher -EventName Changed -Action $action
    Register-ObjectEvent -InputObject $watcher -EventName Created -Action $action
    Register-ObjectEvent -InputObject $watcher -EventName Renamed -Action $action
)

try {
    while ($true) {
        Start-Sleep -Milliseconds 400
        if ($script:PendingTrigger) {
            $elapsed = ((Get-Date) - $script:LastEventTime).TotalMilliseconds
            if ($elapsed -ge $DebounceMs) {
                $script:PendingTrigger = $false
                Write-Host "`n[$(Get-Date -Format 'HH:mm:ss')] Draft change detected. Scanning _drafts/..." -ForegroundColor Cyan
                Invoke-Publisher
            }
        }
    }
}
finally {
    $watcher.EnableRaisingEvents = $false
    foreach ($sub in $subs) {
        Unregister-Event -SubscriptionId $sub.Id -ErrorAction SilentlyContinue
    }
    $watcher.Dispose()
    Write-Host "`n[watch-drafts] Stopped." -ForegroundColor DarkGray
}

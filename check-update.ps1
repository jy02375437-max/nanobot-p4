$current = (npm list -g @grinev/opencode-telegram-bot 2>$null | Select-String -Pattern '@grinev/opencode-telegram-bot@(\d+\.\d+\.\d+)' | ForEach-Object { $_.Matches.Groups[1].Value })
$latest = (npm view @grinev/opencode-telegram-bot version)

if (-not $current) { $current = "not installed" }

Write-Host "Current: $current"
Write-Host "Latest:  $latest"

if ($current -ne $latest) {
    Write-Host "New version available!" -ForegroundColor Green
} else {
    Write-Host "Already up to date." -ForegroundColor Gray
}

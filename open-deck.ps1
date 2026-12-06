# Opens the interview presentation (GitHub Pages root)
$deck = Join-Path $PSScriptRoot "index.html"
if (-not (Test-Path $deck)) {
  Write-Error "Presentation not found: index.html"
  exit 1
}
Start-Process $deck
Write-Host "Opened: $deck"
Write-Host "Controls: Arrow keys / Space = navigate | N = speaker notes"
Write-Host "Cover chips: CV · Job · Docs"

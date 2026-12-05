# Opens the interview deck in the default browser (GitHub Pages root file)
$deck = Join-Path $PSScriptRoot "index.html"
if (-not (Test-Path $deck)) {
  $deck = Join-Path $PSScriptRoot "deck\salesforce-fde-interview-deck.html"
}
if (-not (Test-Path $deck)) {
  Write-Error "Deck not found"
  exit 1
}
Start-Process $deck
Write-Host "Opened: $deck"
Write-Host "Controls: Arrow keys / Space = navigate | N = speaker notes"

# Opens the interview hub (or deck) in the default browser
$hub = Join-Path $PSScriptRoot "index.html"
$deck = Join-Path $PSScriptRoot "deck\salesforce-fde-interview-deck.html"

$target = if (Test-Path $hub) { $hub } elseif (Test-Path $deck) { $deck } else { $null }
if (-not $target) {
  Write-Error "Hub/deck not found"
  exit 1
}

Start-Process $target
Write-Host "Opened: $target"
Write-Host "Hub links to the deck, CV PDF, and job description."
Write-Host "Deck controls: Arrow keys / Space = navigate | N = speaker notes"

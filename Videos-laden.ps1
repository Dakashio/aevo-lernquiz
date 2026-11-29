# Laedt die Kursvideos aus dem privaten GitHub-Release "videos" in den Ordner Videos\ neben der HTML-Datei.
# Voraussetzung: GitHub CLI (winget install GitHub.cli) und einmal "gh auth login" mit deinem Konto.
# Start: Rechtsklick -> "Mit PowerShell ausfuehren". Bereits vorhandene Videos werden uebersprungen.
$ErrorActionPreference = 'Stop'
$repo = 'Dakashio/aevo-lernquiz'
$hier = $PSScriptRoot
$tmp  = Join-Path $hier '_download'
New-Item -ItemType Directory -Force $tmp | Out-Null

$liste = Import-Csv (Join-Path $hier 'videos.csv') -Delimiter ';' -Encoding UTF8
$fehlt = $liste | Where-Object { -not (Test-Path -LiteralPath (Join-Path $hier ($_.Pfad -replace '/', '\'))) }
Write-Host "$($liste.Count - $fehlt.Count) von $($liste.Count) Videos schon da, lade $($fehlt.Count) ..."

foreach ($v in $fehlt) {
  Write-Host "  $($v.Pfad)"
  gh release download videos -R $repo -p $v.Datei -D $tmp --clobber
  $ziel = Join-Path $hier ($v.Pfad -replace '/', '\')
  New-Item -ItemType Directory -Force (Split-Path $ziel) | Out-Null
  Move-Item -LiteralPath (Join-Path $tmp $v.Datei) -Destination $ziel -Force
}
Remove-Item $tmp -Recurse -Force
Write-Host "Fertig. Jetzt AEVO-Lernquiz.html oeffnen." -ForegroundColor Green
Read-Host 'Enter zum Beenden'

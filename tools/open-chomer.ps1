# Opens a homer-bisus folder from a "chomer:" link on the TMAL 1095/B map page.
# Link format: chomer:<gush>/<folder>   e.g. chomer:3991/3784-2021_ttg
param([string]$Url)

$Base = 'P:\2026\260467\Register\Kad-anlt\chomer bisus\TAZARIM'

$rel = $Url -replace '^chomer:(//)?', ''
$rel = [uri]::UnescapeDataString($rel).Trim('/', '\', ' ')

# Accept only "<gush>" or "<gush>/<folder>" made of safe characters.
if ($rel -notmatch '^[0-9]{3,6}(/[A-Za-z0-9_\-]{1,60})?$') { exit 1 }

$parts  = $rel -split '/'
$target = Join-Path $Base $parts[0]
if ($parts.Count -gt 1) {
    $sub = Join-Path $target $parts[1]
    if (Test-Path -LiteralPath $sub) { $target = $sub }
}
if (-not (Test-Path -LiteralPath $target)) { $target = $Base }

Start-Process -FilePath 'explorer.exe' -ArgumentList ('"' + $target + '"')

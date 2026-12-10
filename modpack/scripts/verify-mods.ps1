# Read-only check of a mods folder against modpack/manifest.json.
# Sends only file hashes to the public Modrinth API.
param(
  [Parameter(Mandatory = $true)][string]$ModsFolder,
  [string]$Manifest = (Join-Path $PSScriptRoot '..\manifest.json'),
  [switch]$AllowLayers
)
$ErrorActionPreference = 'Stop'
$lock = Get-Content -Raw -LiteralPath $Manifest | ConvertFrom-Json
$headers = @{ 'User-Agent' = 'calsonnteny/antarctica-100-days (verify-mods)' }
$jars = @(Get-ChildItem -LiteralPath $ModsFolder -Filter '*.jar' -File)
$found = @{}
$problems = 0
foreach ($jar in $jars) {
  $hash = (Get-FileHash -LiteralPath $jar.FullName -Algorithm SHA512).Hash.ToLower()
  try {
    $v = Invoke-RestMethod -Headers $headers -Uri "https://api.modrinth.com/v2/version_file/${hash}?algorithm=sha512"
    $p = Invoke-RestMethod -Headers $headers -Uri "https://api.modrinth.com/v2/project/$($v.project_id)"
  } catch {
    Write-Host "UNKNOWN  $($jar.Name)  (not found on Modrinth, or no connection)"
    $problems++
    continue
  }
  $want = $lock.mods | Where-Object { $_.project -eq $p.slug }
  $later = $lock.layers_after_baseline | Where-Object { $_.project -eq $p.slug }
  if (-not $want -and $AllowLayers -and $later) {
    $expectedVersion = [string]$later.version_to_pin
    if ($expectedVersion -match '^([^\s]+)(?:\s+\(.*\))?$') { $expectedVersion = $Matches[1] }
    if ($p.slug -eq 'lithium' -and $v.version_number -match '0\.26\.0(?!\d)') { Write-Host "WRONG    lithium 0.26.0 is banned"; $problems++ }
    elseif ($v.version_number -ne $expectedVersion) { Write-Host "WRONG    $($p.slug): found $($v.version_number), expected $expectedVersion"; $problems++ }
    elseif ($v.game_versions -notcontains $lock.minecraft.version -or $v.loaders -notcontains 'fabric') { Write-Host "WRONG    $($p.slug): not for $($lock.minecraft.version) Fabric"; $problems++ }
    else { Write-Host "LAYER    $($p.slug) $($v.version_number)  sha512=$($hash.Substring(0,16))" }
  } elseif (-not $want) {
    Write-Host "EXTRA    $($jar.Name)  ($($p.slug))"
    $problems++
  } elseif ($v.version_number -ne $want.version -or $v.game_versions -notcontains $lock.minecraft.version -or $v.loaders -notcontains 'fabric') {
    Write-Host "WRONG    $($p.slug): found $($v.version_number), expected $($want.version)"
    $found[$p.slug] = $true
    $problems++
  } else {
    Write-Host "OK       $($p.slug) $($v.version_number)  sha512=$($hash.Substring(0,16))"
    $found[$p.slug] = $true
  }
}
foreach ($m in $lock.mods) {
  if (-not $found[$m.project]) { Write-Host "MISSING  $($m.project) $($m.version)"; $problems++ }
}
if ($problems -eq 0) { Write-Host 'RESULT: PASS (files only; this is not a game test)' }
else { Write-Host "RESULT: FAIL ($problems problem(s))"; exit 1 }

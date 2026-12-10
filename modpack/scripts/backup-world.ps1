# Zips a world folder. Close the world first.
param(
  [Parameter(Mandatory = $true)][string]$WorldFolder,
  [string]$Destination = (Join-Path $HOME 'Documents\Antarctica-Backups')
)
$ErrorActionPreference = 'Stop'
if (-not (Test-Path -LiteralPath (Join-Path $WorldFolder 'level.dat'))) { throw "No level.dat in $WorldFolder - not a world folder." }
New-Item -ItemType Directory -Force -Path $Destination | Out-Null
$name = Split-Path -Leaf $WorldFolder
$zip = Join-Path $Destination ("{0}_{1}.zip" -f $name, (Get-Date -Format 'yyyyMMdd-HHmmss'))
Compress-Archive -LiteralPath $WorldFolder -DestinationPath $zip
Write-Host "Backup written: $zip"

# Mock-only regression tests for verify-mods.ps1. No network or Minecraft required.
$ErrorActionPreference = 'Stop'
$verifier = Join-Path $PSScriptRoot '..\verify-mods.ps1'
$powerShellExe = Join-Path $PSHOME 'powershell.exe'
$testRoot = Join-Path ([System.IO.Path]::GetTempPath()) ('verify-mods-tests-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $testRoot | Out-Null
$failures = 0

function Invoke-MockCase {
  param(
    [string]$Name,
    [string]$Project,
    [string]$PinnedVersion,
    [string]$ReportedVersion,
    [string]$ExpectedOutput
  )

  $caseRoot = Join-Path $testRoot ([guid]::NewGuid().ToString('N'))
  $modsFolder = Join-Path $caseRoot 'mods'
  New-Item -ItemType Directory -Path $modsFolder -Force | Out-Null
  Set-Content -LiteralPath (Join-Path $modsFolder 'mock.jar') -Value 'mock jar bytes'

  $manifestPath = Join-Path $caseRoot 'manifest.json'
  $manifest = @{
    minecraft = @{ version = '26.3' }
    mods = @()
    layers_after_baseline = @(@{ project = $Project; version_to_pin = $PinnedVersion })
  }
  $manifest | ConvertTo-Json -Depth 6 | Set-Content -LiteralPath $manifestPath -Encoding UTF8

  $childPath = Join-Path $caseRoot 'invoke-verifier.ps1'
  $child = @'
$mockSlug = '__MOCK_SLUG__'
$mockVersion = '__MOCK_VERSION__'
function Invoke-RestMethod {
  param($Headers, [string]$Uri)
  if ($Uri -like '*version_file*') {
    return [pscustomobject]@{
      project_id = 'mock-project'
      version_number = $mockVersion
      game_versions = @('26.3')
      loaders = @('fabric')
    }
  }
  if ($Uri -like '*/project/*') { return [pscustomobject]@{ slug = $mockSlug } }
  throw "Unexpected mock URI: $Uri"
}
. '__VERIFIER__' -ModsFolder '__MODS_FOLDER__' -Manifest '__MANIFEST__' -AllowLayers
'@
  $child = $child.Replace('__MOCK_SLUG__', $Project).
    Replace('__MOCK_VERSION__', $ReportedVersion).
    Replace('__VERIFIER__', $verifier.Replace("'", "''")).
    Replace('__MODS_FOLDER__', $modsFolder.Replace("'", "''")).
    Replace('__MANIFEST__', $manifestPath.Replace("'", "''"))
  Set-Content -LiteralPath $childPath -Value $child -Encoding UTF8

  $output = @(& $powerShellExe -NoProfile -ExecutionPolicy Bypass -File $childPath 2>&1)
  $exitCode = $LASTEXITCODE
  $text = $output -join [Environment]::NewLine
  if ($text -notlike "*$ExpectedOutput*") {
    $script:failures++
    Write-Host "FAIL $Name (exit=$exitCode; output=$text)"
  } else {
    Write-Host "PASS $Name"
  }
}

try {
  Invoke-MockCase 'accepts pinned Lithium layer' 'lithium' 'mc26.3-0.26.6-fabric' 'mc26.3-0.26.6-fabric' 'LAYER    lithium mc26.3-0.26.6-fabric*RESULT: PASS'
  Invoke-MockCase 'rejects unpinned Lithium layer version' 'lithium' 'mc26.3-0.26.6-fabric' 'mc26.3-0.26.5-fabric' 'WRONG    lithium: found mc26.3-0.26.5-fabric, expected mc26.3-0.26.6-fabric*RESULT: FAIL'
  Invoke-MockCase 'accepts FerriteCore pin with source annotation' 'ferrite-core' '9.0.0 (third-party source only)' '9.0.0' 'LAYER    ferrite-core 9.0.0*RESULT: PASS'
} finally {
  Remove-Item -LiteralPath $testRoot -Recurse -Force
}

if ($failures -gt 0) { throw "$failures mock test(s) failed." }
Write-Host 'All verify-mods mock tests passed.'

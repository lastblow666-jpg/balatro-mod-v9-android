param(
    [string]$JavaExe    = "C:\Program Files\Amazon Corretto\jdk25.0.5_1\bin\java.exe",
    [string]$BuildTools = "$env:LOCALAPPDATA\Android\Sdk\build-tools\35.0.0",
    [string]$ApktoolJar = ".\apktool.jar",
    [string]$OutApk     = ".\Balatro-Mod-v9-Android.apk"
)

$ErrorActionPreference = "Stop"
$RepoRoot = Split-Path -Parent $PSScriptRoot
$Decoded  = Join-Path $RepoRoot "android"
$WorkDir  = Join-Path $RepoRoot "build"
$Unsigned = Join-Path $WorkDir "balatro_unsigned.apk"
$Aligned  = Join-Path $WorkDir "balatro_aligned.apk"

$KsPath  = $env:BALATRO_KS_PATH
$KsAlias = $env:BALATRO_KS_ALIAS
$KsPass  = $env:BALATRO_KS_PASS
if (-not $KsPath -or -not $KsAlias -or -not $KsPass) {
    throw "Set BALATRO_KS_PATH, BALATRO_KS_ALIAS, and BALATRO_KS_PASS environment variables before building."
}

New-Item -ItemType Directory -Path $WorkDir -Force | Out-Null
if (Test-Path $Unsigned) { Remove-Item $Unsigned -Force }
if (Test-Path $Aligned)  { Remove-Item $Aligned  -Force }

& $JavaExe -jar $ApktoolJar b $Decoded -o $Unsigned
if ($LASTEXITCODE -ne 0) { throw "apktool failed ($LASTEXITCODE)" }

& (Join-Path $BuildTools "zipalign.exe") -p -f 4 $Unsigned $Aligned
if ($LASTEXITCODE -ne 0) { throw "zipalign failed ($LASTEXITCODE)" }

& (Join-Path $BuildTools "apksigner.bat") sign `
    --ks $KsPath `
    --ks-key-alias $KsAlias `
    --ks-pass "pass:$KsPass" `
    --key-pass "pass:$KsPass" `
    --v1-signing-enabled true `
    --v2-signing-enabled true `
    --v3-signing-enabled true `
    --out $OutApk `
    $Aligned
if ($LASTEXITCODE -ne 0) { throw "apksigner sign failed ($LASTEXITCODE)" }

& (Join-Path $BuildTools "apksigner.bat") verify --verbose $OutApk | Select-String "Verifies|Verified using"
& (Join-Path $BuildTools "zipalign.exe") -c 4 $OutApk
Write-Host "Built and verified: $OutApk"

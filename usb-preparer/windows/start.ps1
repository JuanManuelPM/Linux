$ErrorActionPreference = "Stop"
$ProgressPreference = "SilentlyContinue"
if ($PSVersionTable.PSVersion.Major -lt 6) {
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
}

$tempBase = $env:LINUX_PORTABLE_TEMP_ROOT
if ([string]::IsNullOrWhiteSpace($tempBase) -or -not (Test-Path -LiteralPath $tempBase)) { $tempBase = $env:TEMP }
$tempDir = Join-Path $tempBase ("usb-" + [guid]::NewGuid().ToString("N"))
New-Item -ItemType Directory -Path $tempDir -Force | Out-Null
$target = Join-Path $tempDir "prepare.ps1"
$sourceRef = $env:LINUX_PORTABLE_SOURCE_REF
if ([string]::IsNullOrWhiteSpace($sourceRef)) { $sourceRef = "main" }
if ($sourceRef -ne "main" -and $sourceRef -notmatch "^[a-f0-9]{40}$") { throw "Referencia de código no válida." }
$uri = "https://raw.githubusercontent.com/JuanManuelPM/Linux/$sourceRef/usb-preparer/windows/prepare.ps1"

try {
    Invoke-WebRequest -UseBasicParsing -Uri $uri -OutFile $target -TimeoutSec 60
    if ((Get-Item -LiteralPath $target).Length -lt 5000) {
        throw "El preparador descargado parece incompleto."
    }
    & $target
}
finally {
    if (Test-Path -LiteralPath $tempDir) {
        Remove-Item -LiteralPath $tempDir -Recurse -Force -ErrorAction SilentlyContinue
    }
}

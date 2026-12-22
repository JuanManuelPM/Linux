$ErrorActionPreference = "Stop"
$ProgressPreference = "SilentlyContinue"
if ($PSVersionTable.PSVersion.Major -lt 6) {
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
}

$tempDir = Join-Path $env:TEMP ("LinuxPortable-USB-" + [guid]::NewGuid().ToString("N"))
New-Item -ItemType Directory -Path $tempDir -Force | Out-Null
$target = Join-Path $tempDir "prepare.ps1"
$uri = "https://raw.githubusercontent.com/JuanManuelPM/Linux/main/usb-preparer/windows/prepare.ps1"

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

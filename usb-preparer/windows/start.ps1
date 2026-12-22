$ErrorActionPreference = "Stop"
$ProgressPreference = "SilentlyContinue"
if ($PSVersionTable.PSVersion.Major -lt 6) { [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12 }
$uri = "https://raw.githubusercontent.com/JuanManuelPM/Linux/main/usb-preparer/windows/prepare.ps1"
$target = Join-Path $env:TEMP "LinuxPortable-USB-Preparer.ps1"
$downloaded = $false
for ($attempt = 1; $attempt -le 3; $attempt++) {
    try {
        Invoke-WebRequest -UseBasicParsing -Uri $uri -OutFile $target -TimeoutSec 60
        if ((Get-Item -LiteralPath $target).Length -lt 5000) { throw "El script descargado parece incompleto." }
        $downloaded = $true
        break
    } catch {
        if ($attempt -eq 3) { throw "No se pudo descargar el preparador desde GitHub después de 3 intentos: $_" }
        Start-Sleep -Seconds (2 * $attempt)
    }
}
if (-not $downloaded) { throw "Descarga incompleta." }
Write-Host "Linux Portable: iniciando preparador USB..." -ForegroundColor Cyan
$arguments = '-NoProfile -ExecutionPolicy Bypass -File "' + $target + '"'
$process = Start-Process -FilePath "powershell.exe" -ArgumentList $arguments -Wait -PassThru
if ($process.ExitCode -ne 0) { throw "El preparador terminó con código $($process.ExitCode)." }

$ErrorActionPreference = "Stop"
$ProgressPreference = "SilentlyContinue"
if ($PSVersionTable.PSVersion.Major -lt 6) {
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
}

$asset = "linux-portable-windows-amd64.exe"
$releaseBase = "https://github.com/JuanManuelPM/Linux/releases/latest/download/"
$tempBase = $env:TEMP
$tempBases = @($env:TEMP, $env:TMP) | Where-Object { -not [string]::IsNullOrWhiteSpace($_) } | Select-Object -Unique
foreach ($base in $tempBases) {
    Get-ChildItem -LiteralPath $base -Directory -ErrorAction SilentlyContinue |
        Where-Object { $_.Name -like "LinuxPortable-*" -or $_.Name -like "linux-portable-update-*" } |
        ForEach-Object {
            $ownerFile = Join-Path $_.FullName ".owner.pid"
            if (Test-Path -LiteralPath $ownerFile) {
                $ownerText = (Get-Content -LiteralPath $ownerFile -Raw).Trim()
                $ownerId = 0
                if ([int]::TryParse($ownerText, [ref]$ownerId) -and -not (Get-Process -Id $ownerId -ErrorAction SilentlyContinue)) {
                    Remove-Item -LiteralPath $_.FullName -Recurse -Force -ErrorAction SilentlyContinue
                }
            }
        }
}

$tempDir = Join-Path $tempBase ("LinuxPortable-" + [guid]::NewGuid().ToString("N"))
New-Item -ItemType Directory -Path $tempDir -Force | Out-Null

try {
    Set-Content -LiteralPath (Join-Path $tempDir ".owner.pid") -Value $PID -NoNewline
    $binary = Join-Path $tempDir $asset
    $checksums = Join-Path $tempDir "checksums.txt"

    Write-Host ""
    Write-Host "  LINUX PORTABLE" -ForegroundColor Cyan
    Write-Host "  Preparando tu espacio temporal..." -ForegroundColor DarkGray

    Invoke-WebRequest -UseBasicParsing -Uri ($releaseBase + $asset) -OutFile $binary -TimeoutSec 120
    Invoke-WebRequest -UseBasicParsing -Uri ($releaseBase + "checksums.txt") -OutFile $checksums -TimeoutSec 30

    $pattern = '^\s*([0-9a-fA-F]{64})\s+\*?' + [regex]::Escape($asset) + '$'
    $line = Get-Content -LiteralPath $checksums | Where-Object { $_ -match $pattern } | Select-Object -First 1
    if (-not $line) { throw "El release no contiene un SHA-256 válido para $asset." }

    $expected = [regex]::Match($line, $pattern).Groups[1].Value.ToLowerInvariant()
    $actual = (Get-FileHash -LiteralPath $binary -Algorithm SHA256).Hash.ToLowerInvariant()
    if ($actual -ne $expected) { throw "El SHA-256 no coincide. El binario no se ejecutará." }

    Write-Host "  Verificación SHA-256: PASS" -ForegroundColor Green
    Write-Host "  La aplicación no se instala. Se elimina al cerrar." -ForegroundColor DarkGray
    Write-Host ""

    & $binary
    if ($LASTEXITCODE -ne 0) {
        throw "Linux Portable terminó con código $LASTEXITCODE."
    }
}
finally {
    if (Test-Path -LiteralPath $tempDir) {
        Remove-Item -LiteralPath $tempDir -Recurse -Force -ErrorAction SilentlyContinue
    }
}

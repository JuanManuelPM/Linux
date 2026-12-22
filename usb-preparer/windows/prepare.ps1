$principal = New-Object Security.Principal.WindowsPrincipal([Security.Principal.WindowsIdentity]::GetCurrent())
if (-not $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    $argsLine = '-NoProfile -ExecutionPolicy Bypass -File "' + $PSCommandPath + '"'
    $elevated = Start-Process -FilePath "powershell.exe" -Verb RunAs -ArgumentList $argsLine -Wait -PassThru
    if ($elevated.ExitCode -ne 0) { throw "El preparador elevado terminó con código $($elevated.ExitCode)." }
    return
}
$ErrorActionPreference = "Stop"
$ProgressPreference = "SilentlyContinue"
if ($PSVersionTable.PSVersion.Major -lt 6) { [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12 }
$tempBase = $env:LINUX_PORTABLE_TEMP_ROOT
if ([string]::IsNullOrWhiteSpace($tempBase) -or -not (Test-Path -LiteralPath $tempBase)) { $tempBase = $env:TEMP }
$WorkRoot = Join-Path $tempBase ("usb-work-" + [guid]::NewGuid().ToString("N"))
New-Item -ItemType Directory -Path $WorkRoot -Force | Out-Null
try {
$UiPath = Join-Path $WorkRoot "terminal.ps1"
$sourceRef = $env:LINUX_PORTABLE_SOURCE_REF
if ([string]::IsNullOrWhiteSpace($sourceRef)) { $sourceRef = "main" }
if ($sourceRef -ne "main" -and $sourceRef -notmatch "^[a-f0-9]{40}$") { throw "Referencia de código no válida." }
$RepoRaw = "https://raw.githubusercontent.com/JuanManuelPM/Linux/$sourceRef"
$UiUrl = "$RepoRaw/ui/powershell/terminal.ps1"
Invoke-WebRequest -UseBasicParsing -Uri $UiUrl -OutFile $UiPath -TimeoutSec 30
if ((Get-Item -LiteralPath $UiPath).Length -lt 1000) { throw "El módulo visual descargado está incompleto." }
$ThemeDir = Join-Path $WorkRoot "themes"
New-Item -ItemType Directory -Force -Path $ThemeDir | Out-Null
foreach ($themeName in @("default","minimal","matrix")) {
    $themeUri = "$RepoRaw/ui/powershell/themes/$themeName.psd1"
    Invoke-WebRequest -UseBasicParsing -Uri $themeUri -OutFile (Join-Path $ThemeDir "$themeName.psd1") -TimeoutSec 30
}
. $UiPath
Write-LPBanner
Show-LPSystem
$Cache = Join-Path $env:LOCALAPPDATA "LinuxPortable\ISO"
$Work = Join-Path $WorkRoot "Ventoy"
New-Item -ItemType Directory -Force -Path $Cache,$Work | Out-Null
function Abort([string]$m) { throw $m }
function Hash([string]$p,[string]$a) { (Get-FileHash -LiteralPath $p -Algorithm $a).Hash.ToLowerInvariant() }

Write-LPSection 'PREPARACIÓN Y VERIFICACIÓN'

# Bootstrap GnuPG automatically. Prefer WinGet; use the official Gpg4win installer
# as a fallback. The official installer supports silent mode (/S).
if (-not (Get-Command gpg.exe -ErrorAction SilentlyContinue)) {
    Write-Host "GnuPG no está instalado. Preparando dependencia automáticamente..." -ForegroundColor Yellow
    $winget = Get-Command winget.exe -ErrorAction SilentlyContinue
    if ($winget) {
        & $winget.Source install --id GnuPG.Gpg4win --exact --silent --accept-package-agreements --accept-source-agreements
        if ($LASTEXITCODE -ne 0) { Write-Host "WinGet no pudo instalar Gpg4win; probando instalador oficial..." -ForegroundColor Yellow }
    }
    if (-not (Get-Command gpg.exe -ErrorAction SilentlyContinue)) {
        $downloadPage = (Invoke-WebRequest -UseBasicParsing -Uri "https://www.gpg4win.org/download.html").Content
        $match = [regex]::Match($downloadPage, 'gpg4win-latest\.exe')
        if (-not $match.Success) { Abort "No se pudo resolver el instalador oficial de Gpg4win." }
        $installer = Join-Path $Work "gpg4win-latest.exe"
        Invoke-WebRequest -UseBasicParsing -Uri "https://files.gpg4win.org/gpg4win-latest.exe" -OutFile $installer
        $signature = Get-AuthenticodeSignature -FilePath $installer
        if ($signature.Status -ne "Valid") { Abort "El instalador de Gpg4win no tiene una firma Authenticode válida. Se canceló." }
        $publisher = [string]$signature.SignerCertificate.Subject
        if ($publisher -notmatch "Gpg4win|Intevation|g10 Code") { Abort "El editor del instalador no coincide con Gpg4win: $publisher" }
        $proc = Start-Process -FilePath $installer -ArgumentList "/S" -Wait -PassThru
        if ($proc.ExitCode -ne 0) { Abort "La instalación silenciosa de Gpg4win falló: $($proc.ExitCode)" }
    }
    $candidates = @(
        "$env:ProgramFiles\GnuPG\bin\gpg.exe",
        "${env:ProgramFiles(x86)}\GnuPG\bin\gpg.exe",
        "$env:ProgramFiles\Gpg4win\bin\gpg.exe"
    )
    foreach ($candidate in $candidates) {
        if (Test-Path $candidate) { $env:PATH = "$(Split-Path $candidate);$env:PATH"; break }
    }
}
if (-not (Get-Command gpg.exe -ErrorAction SilentlyContinue)) { Abort "No se pudo instalar o localizar GnuPG. No se modificó el pendrive." }
& gpg.exe --version | Select-Object -First 1

# Debian Stable directory: resolve the current amd64 DVD-1 filename.
$base = "https://cdimage.debian.org/debian-cd/current/amd64/iso-dvd/"
$html = (Invoke-WebRequest -Uri $base -UseBasicParsing).Content
$names = [regex]::Matches($html,'href="(debian-[0-9.]+-amd64-DVD-1\.iso)"') | ForEach-Object { $_.Groups[1].Value }
if (-not $names) { Abort "No se encontró una ISO DVD-1 oficial en Debian Stable." }
$isoName = $names | Sort-Object { [version]([regex]::Match($_,"[0-9.]+").Value) } -Descending | Select-Object -First 1
$sums = Join-Path $Work "SHA512SUMS"
$sig = Join-Path $Work "SHA512SUMS.sign"
Invoke-WebRequest -UseBasicParsing -Uri ($base+"SHA512SUMS") -OutFile $sums
Invoke-WebRequest -UseBasicParsing -Uri ($base+"SHA512SUMS.sign") -OutFile $sig
& gpg.exe --keyserver hkps://keyring.debian.org --recv-keys 0x6294BE9B
if ($LASTEXITCODE -ne 0) { Abort "No se pudo obtener la clave pública Debian." }
$fpr = (& gpg.exe --with-colons --fingerprint 0x6294BE9B) -join "`n"
if ($fpr -notmatch "DF9B9C49EAA929842584358D76DA87E80D6294BE9B") { Abort "Huella de clave Debian incorrecta." }
& gpg.exe --verify $sig $sums
if ($LASTEXITCODE -ne 0) { Abort "La firma de SHA512SUMS no es válida." }
$sumLine = Get-Content $sums | Where-Object { $_ -match ("\s"+[regex]::Escape($isoName)+"$") } | Select-Object -First 1
if (-not $sumLine) { Abort "El ISO no aparece en el manifiesto firmado." }
$expected = (($sumLine -split '\s+')[0]).ToLowerInvariant()
$iso = Join-Path $Cache $isoName
if (-not (Test-Path $iso)) {
    Write-Host "Descargando $isoName..."
    $previousProgressPreference = $ProgressPreference
    $ProgressPreference = "Continue"
    try { Invoke-WebRequest -UseBasicParsing -Uri ($base+$isoName) -OutFile $iso }
    finally { $ProgressPreference = $previousProgressPreference }
}
if ((Hash $iso "SHA512") -ne $expected) { Remove-Item $iso -Force; Abort "SHA-512 incorrecto. ISO descartada." }
Write-Host "ISO Debian verificada: $isoName" -ForegroundColor Green

# Download official Ventoy Windows package and require its release checksum.
$release = Invoke-RestMethod "https://api.github.com/repos/ventoy/Ventoy/releases/latest"
$zipAsset = $release.assets | Where-Object { $_.name -match '^ventoy-[0-9.]+-windows\.zip$' } | Select-Object -First 1
$sumAsset = $release.assets | Where-Object { $_.name -eq 'sha256.txt' } | Select-Object -First 1
if (-not $zipAsset -or -not $sumAsset) { Abort "Release de Ventoy sin ZIP Windows o checksum." }
$zip = Join-Path $Work $zipAsset.name
$ventoySums = Join-Path $Work "ventoy-sha256.txt"
Invoke-WebRequest -UseBasicParsing -Uri $zipAsset.browser_download_url -OutFile $zip
Invoke-WebRequest -UseBasicParsing -Uri $sumAsset.browser_download_url -OutFile $ventoySums
$ventoyLine = Get-Content $ventoySums | Where-Object { $_ -match [regex]::Escape($zipAsset.name) } | Select-Object -First 1
if (-not $ventoyLine) { Abort "Ventoy no publicó checksum para el ZIP." }
$ventoyHash = (($ventoyLine -split '\s+')[0]).ToLowerInvariant()
if ((Hash $zip "SHA256") -ne $ventoyHash) { Abort "SHA-256 de Ventoy incorrecto." }

Show-LPDisks
$disks = @(Get-Disk | Where-Object { $_.BusType -eq "USB" -and -not $_.IsBoot -and -not $_.IsSystem })
if (-not $disks) { Abort "No se detectaron pendrives USB elegibles." }
Write-LPSection 'SELECCIÓN DEL PENDRIVE'
$disks | ForEach-Object {
    Write-Host ("  USB DISK {0}: {1} | {2} GB | SERIAL: {3}" -f $_.Number,$_.FriendlyName,[math]::Round($_.Size/1GB,1),$_.SerialNumber) -ForegroundColor White
}
$number = Read-Host "Número físico del pendrive"
if ($number -notmatch '^\d+$') { Abort "Número inválido." }
$disk = $disks | Where-Object Number -eq ([int]$number) | Select-Object -First 1
if (-not $disk -or [string]::IsNullOrWhiteSpace([string]$disk.SerialNumber)) { Abort "Dispositivo no válido o sin serial." }
if ($disk.Size -lt 16GB) { Abort "Se recomienda y requiere un pendrive de al menos 16 GB para la ISO DVD-1." }
$ventoyPresent = @(Get-Partition -DiskNumber $disk.Number -ErrorAction SilentlyContinue | Get-Volume -ErrorAction SilentlyContinue | Where-Object FileSystemLabel -eq "Ventoy").Count -gt 0
$mode = if ($ventoyPresent) { "/U" } else { "/I" }
if ($mode -eq "/I") { Write-Host "ATENCIÓN: la primera instalación borra todo el pendrive." -ForegroundColor Red }
$confirmation = "ERASE-" + ([string]$disk.SerialNumber).Trim()
Write-Host "Destino: $($disk.FriendlyName), $([math]::Round($disk.Size/1GB,1)) GB, serial $($disk.SerialNumber)"
if ((Read-Host "Escribí exactamente $confirmation") -cne $confirmation) { Abort "Confirmación incorrecta." }

Expand-Archive -LiteralPath $zip -DestinationPath $Work -Force
$exe = Get-ChildItem $Work -Filter "Ventoy2Disk.exe" -Recurse | Select-Object -First 1
if (-not $exe) { Abort "No se encontró Ventoy2Disk.exe." }
Push-Location $exe.DirectoryName
try {
    & $exe.FullName VTOYCLI $mode "/PhyDrive:$($disk.Number)" /GPT
    if ($LASTEXITCODE -ne 0) { Abort "Ventoy falló con código $LASTEXITCODE." }
} finally { Pop-Location }
Start-Sleep -Seconds 8
$volume = Get-Partition -DiskNumber $disk.Number -ErrorAction SilentlyContinue | Get-Volume -ErrorAction SilentlyContinue | Where-Object FileSystemLabel -eq "Ventoy" | Select-Object -First 1
if (-not $volume -or -not $volume.DriveLetter) { Abort "No se pudo montar la partición Ventoy." }
$dest = "$($volume.DriveLetter):\ISO"
$meta = "$($volume.DriveLetter):\LINUX-PORTABLE"
New-Item -ItemType Directory -Force -Path $dest,$meta | Out-Null
$usbIso = Join-Path $dest $isoName
Copy-Item -LiteralPath $iso -Destination $usbIso -Force
if ((Hash $usbIso "SHA512") -ne $expected) { Abort "La lectura de verificación desde el pendrive falló." }
@"
Linux Portable USB
Debian ISO: ISO/$isoName
SHA512: $expected
Debian SHA512SUMS signature: verified
Ventoy release: $($release.tag_name)
Prepared: $(Get-Date -Format o)
"@ | Set-Content -Encoding UTF8 (Join-Path $meta "MANIFEST.txt")
Write-Host "`nPASS: USB preparado y el ISO quedó guardado en ISO\$isoName" -ForegroundColor Green
Write-Host "En el próximo uso de este mismo pendrive no hace falta descargar ni flashear de nuevo."

}
finally {
    if (Test-Path -LiteralPath $WorkRoot) {
        Remove-Item -LiteralPath $WorkRoot -Recurse -Force -ErrorAction SilentlyContinue
    }
}

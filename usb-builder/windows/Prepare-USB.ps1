#requires -RunAsAdministrator
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
$Version = '1.1.19'
$VentoyHash = '08c5b2ffabcb81da89eb24fc3607842cb58ada3ee67579f16682208aef685b00'
$IsoName = 'debian-13.8.0-amd64-netinst.iso'
$IsoUrl = 'https://cdimage.debian.org/debian-cd/13.8.0/amd64/iso-cd/' + $IsoName
$SumsUrl = 'https://cdimage.debian.org/debian-cd/13.8.0/amd64/iso-cd/SHA512SUMS'
$Work = Join-Path $env:LOCALAPPDATA 'LinuxPortable\USBBuilder'
New-Item -ItemType Directory -Force -Path $Work | Out-Null
function Stop-Now($Message) { Write-Host "`n[ERROR] $Message" -ForegroundColor Red; exit 1 }

Write-Host 'LINUX PORTABLE / USB BUILDER' -ForegroundColor Cyan
Write-Host 'Primera instalación de Ventoy BORRA TODO el USB seleccionado.'
$disks = Get-Disk | Where-Object { $_.BusType -eq 'USB' -and $_.Size -gt 0 } | Sort-Object Number
if (-not $disks) { Stop-Now 'No se detectaron discos USB. Conectá el pendrive y repetí.' }
foreach ($d in $disks) {
  $parts = @(Get-Partition -DiskNumber $d.Number -ErrorAction SilentlyContinue)
  $vols = @($parts | Get-Volume -ErrorAction SilentlyContinue)
  $files = @($vols | Where-Object DriveLetter | ForEach-Object { Get-ChildItem "$($_.DriveLetter):\" -Force -ErrorAction SilentlyContinue | Select-Object -First 12 -ExpandProperty Name })
  [pscustomobject]@{ Number=$d.Number; Model=$d.FriendlyName; SizeGB=[math]::Round($d.Size/1GB,2); Serial=$d.SerialNumber; Partitions=$parts.Count; ExistingFiles=($files -join ', ') } | Format-List
}
$selected = Read-Host 'Escribí el NÚMERO del disco USB que querés preparar'
if ($selected -notmatch '^\d+$') { Stop-Now 'Número de disco inválido.' }
$disk = Get-Disk -Number ([int]$selected)
if ($disk.BusType -ne 'USB') { Stop-Now 'El dispositivo seleccionado no figura como USB. Abortado.' }
Write-Host "SE VA A BORRAR: Disco $($disk.Number) | $($disk.FriendlyName) | $([math]::Round($disk.Size/1GB,2)) GB" -ForegroundColor Yellow
$confirm = Read-Host "Para confirmar, escribí exactamente BORRAR DISCO $($disk.Number)"
if ($confirm -cne "BORRAR DISCO $($disk.Number)") { Stop-Now 'Confirmación incorrecta. No se modificó el USB.' }

$zip = Join-Path $Work "ventoy-$Version-windows.zip"
$url = "https://github.com/ventoy/Ventoy/releases/download/v$Version/ventoy-$Version-windows.zip"
if (!(Test-Path $zip)) { Invoke-WebRequest -Uri $url -OutFile $zip }
$actual = (Get-FileHash $zip -Algorithm SHA256).Hash.ToLower()
if ($actual -ne $VentoyHash) { Remove-Item $zip -Force; Stop-Now "SHA-256 de Ventoy no coincide. Esperado $VentoyHash; obtenido $actual" }
$extract = Join-Path $Work "ventoy-$Version"
if (!(Test-Path $extract)) { Expand-Archive -Path $zip -DestinationPath $extract -Force }
$exe = Get-ChildItem $extract -Filter Ventoy2Disk.exe -Recurse | Select-Object -First 1 -ExpandProperty FullName
if (!$exe) { Stop-Now 'No se encontró Ventoy2Disk.exe en el paquete validado.' }

$ventoyPresent = $false
$vols = @(Get-Partition -DiskNumber $disk.Number | Get-Volume -ErrorAction SilentlyContinue)
$ventoyPresent = [bool]($vols | Where-Object { $_.FileSystemLabel -eq 'Ventoy' })
if ($ventoyPresent) {
  Write-Host 'Ventoy detectado: actualización no destructiva.'
  & $exe VTOYCLI /U "/PhyDrive:$($disk.Number)"
} else {
  & $exe VTOYCLI /I "/PhyDrive:$($disk.Number)" /GPT /FS:exFAT
}
if ($LASTEXITCODE -ne 0) { Stop-Now "Ventoy terminó con código $LASTEXITCODE. No continúo." }
Start-Sleep -Seconds 4
$target = Get-Partition -DiskNumber $disk.Number | Where-Object { $_.Size -gt 500MB } | Sort-Object Size -Descending | Select-Object -First 1
if (!$target) { Stop-Now 'No pude identificar la partición de datos.' }
if (!$target.DriveLetter) { $target = $target | Add-PartitionAccessPath -AssignDriveLetter }
$root = "$($target.DriveLetter):\"
$isoDir = Join-Path $root 'ISO\Debian'
New-Item -ItemType Directory -Force -Path $isoDir | Out-Null
$local = @((Join-Path (Get-Location) $IsoName), (Join-Path (Join-Path $HOME 'Downloads') $IsoName), (Join-Path $Work $IsoName), (Join-Path $root "ISO\Debian\$IsoName"))
$iso = $local | Where-Object { Test-Path $_ } | Select-Object -First 1
if (!$iso) { $iso = Join-Path $Work $IsoName; Invoke-WebRequest -Uri $IsoUrl -OutFile $iso }
$sums = Join-Path $Work 'SHA512SUMS'
Invoke-WebRequest -Uri $SumsUrl -OutFile $sums
$line = Select-String -Path $sums -Pattern ([regex]::Escape($IsoName) + '$') | Select-Object -First 1
if (!$line) { Stop-Now 'SHA512SUMS no contiene la ISO exacta.' }
$expected = ($line.Line -split '\s+')[0].ToLower()
$got = (Get-FileHash $iso -Algorithm SHA512).Hash.ToLower()
if ($got -ne $expected) { Stop-Now "SHA-512 incorrecto. Esperado $expected; obtenido $got" }
$dest = Join-Path $isoDir $IsoName
if ((Resolve-Path $iso).Path -ne (Resolve-Path $dest -ErrorAction SilentlyContinue).Path) { Copy-Item $iso $dest -Force }
$copied = (Get-FileHash $dest -Algorithm SHA512).Hash.ToLower()
if ($copied -ne $expected) { Remove-Item $dest -Force; Stop-Now 'La copia de la ISO falló la verificación.' }
Set-Content -Path "$dest.sha512" -Value "$expected  $IsoName" -Encoding ascii
New-Item -ItemType Directory -Force -Path (Join-Path $root 'DATA'),(Join-Path $root 'SYSTEM'),(Join-Path $root 'AI\models') | Out-Null
Write-Host "`n[OK] USB preparado. ISO verificada: $dest" -ForegroundColor Green
Write-Host 'Expulsá el dispositivo de forma segura.'
Write-Host 'NOTA: SHA512SUMS se obtuvo por HTTPS desde Debian; esta versión aún no valida su firma OpenPGP.'

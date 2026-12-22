# Windows

Requisitos: Windows 10/11, PowerShell (el script solicita elevación automáticamente) y Gpg4win (GnuPG).

1. Abrí PowerShell como Administrador.
2. Descargá el script desde el repositorio y revisalo.
3. Ejecutalo desde esa misma ventana:

```powershell
$p = "$env:TEMP\linux-usb-preparer.ps1"; Invoke-WebRequest -UseBasicParsing -Uri https://raw.githubusercontent.com/JuanManuelPM/Linux/main/usb-preparer/windows/prepare.ps1 -OutFile $p; notepad $p; & $p
```

El script resuelve Debian Stable, valida la firma de SHA512SUMS y el SHA-512 de la ISO, valida el ZIP de Ventoy contra el checksum del release, muestra discos USB y pide el serial como confirmación. La primera instalación borra el USB; una actualización de Ventoy existente conserva la partición de datos.

No ejecutes desde una ventana no elevada. No elijas un dispositivo que no hayas identificado físicamente.
